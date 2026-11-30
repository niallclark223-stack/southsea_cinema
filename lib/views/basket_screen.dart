import 'package:flutter/material.dart';
import 'package:southsea_cinema/database/cinema_db.dart';
import 'package:southsea_cinema/models/cart_item.dart';
import 'package:southsea_cinema/models/order_record.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

class BasketScreen extends StatefulWidget {
  const BasketScreen({super.key});

  @override
  State<BasketScreen> createState() {
    return _BasketScreenState();
  }
}

class _BasketScreenState extends State<BasketScreen> {
  String _confirmationMessage = '';
  List<OrderRecord> _orders = [];

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    try {
      final List<OrderRecord> orders = await CinemaDatabase.instance.getOrders();
      if (!mounted) return;
      setState(() {
        _orders = orders;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _orders = [];
      });
    }
  }

  String _buildSummary(List<CartItem> items) {
    final List<String> parts = [];
    for (final CartItem item in items) {
      parts.add('${item.quantity} x ${item.movie.name}');
    }
    return parts.join(', ');
  }

  String _formatDate(DateTime now) {
    final String day = now.day.toString().padLeft(2, '0');
    final String month = now.month.toString().padLeft(2, '0');
    final String hour = now.hour.toString().padLeft(2, '0');
    final String minute = now.minute.toString().padLeft(2, '0');
    return '$day/$month/${now.year} $hour:$minute';
  }

  void _remove(String movieId) {
    setState(() {
      BasketRepository.instance.removeItem(movieId);
    });
  }

  Future<void> _checkout() async {
    final BasketRepository basket = BasketRepository.instance;
    final List<CartItem> items = basket.getItems();
    if (items.isEmpty) {
      return;
    }

    try {
      final int orderNumber =
          await CinemaDatabase.instance.getNextOrderNumber();
      final OrderRecord order = OrderRecord(
        orderNumber: orderNumber,
        summary: _buildSummary(items),
        total: basket.total,
        date: _formatDate(DateTime.now()),
      );
      await CinemaDatabase.instance.insertOrder(order);
      basket.clear();
      if (!mounted) return;
      setState(() {
        _confirmationMessage = 'Booking #$orderNumber confirmed. Thank you!';
      });
      await _loadOrders();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _confirmationMessage = 'Could not save your booking. Please try again.';
      });
    }
  }

  Widget _buildPastBookings() {
    final Widget list;
    if (_orders.isEmpty) {
      list = const Text('No past bookings yet');
    } else {
      list = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final OrderRecord order in _orders)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('Booking #${order.orderNumber}'),
              subtitle: Text('${order.summary}\n${order.date}'),
              isThreeLine: true,
              trailing: Text('£${order.total.toStringAsFixed(2)}'),
            ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 32),
        const Text(
          'Past bookings',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        list,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final BasketRepository basket = BasketRepository.instance;
    final List<CartItem> items = basket.getItems();

    final Widget content;
    if (items.isEmpty) {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Your basket is empty'),
          if (_confirmationMessage.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(_confirmationMessage),
          ],
        ],
      );
    } else {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final CartItem item in items)
            ListTile(
              title: Text(item.movie.name),
              subtitle: Text(
                '${item.quantity} x ${item.movie.formattedPrice}',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('£${item.lineTotal.toStringAsFixed(2)}'),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _remove(item.movie.id),
                  ),
                ],
              ),
            ),
          const Divider(),
          Text(
            'Total: £${basket.total.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          if (_confirmationMessage.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(_confirmationMessage),
          ],
          const SizedBox(height: 16),
          PrimaryButton(label: 'Checkout', onPressed: _checkout),
        ],
      );
    }

    return Scaffold(
      drawer: const NavDrawer(),
      appBar: AppBar(
        title: const Text('My Basket'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            content,
            _buildPastBookings(),
          ],
        ),
      ),
    );
  }
}