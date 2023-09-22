import 'package:flutter/material.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({Key? key}) : super(key: key);

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Checkout",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(
            Icons.arrow_back,
            size: 30,
          ),
        ),
      ),
      body: Column(
        children: <Widget>[
          _buildScheduleInfo(),
          const SizedBox(height: 10),
          _buildAddressInfo(),
          const SizedBox(height: 5),
          _buildPromoInfo(),
          const SizedBox(
            height: 4,
          ),
          // Additional Info ListTile
          const ListTile(
            title: Row(
              children: [
                Icon(Icons.settings_outlined, size: 30),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    "Additional Info",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Serif',
                    ),
                  ),
                ),
              ],
            ),
            subtitle: Padding(
              padding: EdgeInsets.all(5.0),
              child: TextField(
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Write here....',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomSheet: _buildBottomSheet(),
    );
  }

  Widget _buildScheduleInfo() {
    return const Row(
      children: [
        Expanded(
          child: ListTile(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Schedule Date",
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "24",
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            subtitle: Text(
              "Mar 2023",
              style: TextStyle(
                  fontFamily: 'Serif', fontSize: 18, color: Colors.black54),
            ),
          ),
        ),
        Expanded(
          child: ListTile(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "Schedule time",
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "24:00",
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            subtitle: Text(
              "Mar 2023",
              textAlign: TextAlign.end,
              style: TextStyle(
                  fontFamily: 'Serif', fontSize: 18, color: Colors.black54),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddressInfo() {
    return ListTile(
      title: const Row(
        children: [
          Icon(Icons.map_outlined, size: 30),
          Text(
            "Address",
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      subtitle: const Padding(
        padding: EdgeInsets.only(left: 10),
        child: Text(
          "Sewree X Road, Badalaa West Mumbai 400022",
          style: TextStyle(
              fontFamily: 'Serif', fontSize: 18, color: Colors.black54),
        ),
      ),
      trailing: TextButton(
        onPressed: () {
          // Handle the address change button click
        },
        child: Container(
          height: 50,
          width: 83,
          child: const Row(
            children: [
              Icon(Icons.edit, size: 20),
              Text(
                "Change",
                style: TextStyle(fontFamily: 'Serif', fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPromoInfo() {
    return ListTile(
      title: const Text(
        "Promo",
        style: TextStyle(
          fontFamily: 'Serif',
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      leading: const Icon(Icons.local_offer_outlined, size: 30),
      trailing: TextButton(
        onPressed: () {},
        child: Container(
          height: 50,
          width: 56,
          child: const Row(
            children: [
              Icon(Icons.add, size: 20),
              Text(
                "Add",
                style: TextStyle(fontFamily: 'Serif', fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSheet() {
    return Container(
      height: 80,
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 2),
                child: Text(
                  'Total',
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  '100 Rs',
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 17,
                  ),
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {},
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all<Color>(Colors.teal),
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            child: const Row(
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "Place Order",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
