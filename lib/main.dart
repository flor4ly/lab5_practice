import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 5 Practice',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // For TextField practice
  TextEditingController _nameController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Widget Practice'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
      
            Text('1. Container Practice:', 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            
        
            Container(
              padding: const EdgeInsets.all(16.0),
              color: Colors.redAccent,
              height: 150,
              width: 100,
              child: const Icon(Icons.home, color: Colors.white),
            ),
            
            SizedBox(height: 20),
            
      
            Container(
              padding: const EdgeInsets.all(16.0),
              margin: const EdgeInsets.all(20.0), 
              height: 150,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.redAccent, 
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(Icons.home, color: Colors.white),
            ),
            
            SizedBox(height: 30),
            
   
            Text('2. Column & Row Practice:', 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            
         
            Column(
              crossAxisAlignment: CrossAxisAlignment.start, 
              children: const <Widget>[
                Icon(Icons.star, size: 50),
                Icon(Icons.star, size: 50),
                Icon(Icons.star, size: 50),
                Icon(Icons.favorite, size: 50), // Task 1: Added more children
                Icon(Icons.thumb_up, size: 50),
              ],
            ),
            
            SizedBox(height: 20),
            
        
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Task 3
              children: const <Widget>[
                Icon(Icons.star, size: 50),
                Icon(Icons.star, size: 50),
                Icon(Icons.star, size: 50),
                Icon(Icons.favorite, size: 50),
                Icon(Icons.thumb_up, size: 50),
              ],
            ),
            
            SizedBox(height: 30),
            
         
            Text('3. TextField Practice:', 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            
     
            TextField(
              controller: _nameController, 
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter your name',
                icon: Icon(Icons.person), 
              ),
            ),
            
            SizedBox(height: 10),
            
     
            TextField(
              controller: _passwordController, 
              obscureText: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter your password',
                icon: Icon(Icons.lock),
              ),
            ),
            
            SizedBox(height: 30),
            
      
            Text('4. Expanded & Flex Practice:', 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            
            
            Row(
              children: <Widget>[
                Expanded(
                  flex: 1,
                  child: Container(width: 100, height: 100, color: Colors.red),
                ),
                Expanded(
                  flex: 2, 
                  child: Container(height: 100, color: Colors.green),
                ),
              ],
            ),
            
            SizedBox(height: 20),
            
      
            Container(
              height: 200,
              child: Column(
                children: <Widget>[
                  Expanded(
                    flex: 1,
                    child: Container(width: 100, height: 100, color: Colors.red),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(width: 100, color: Colors.green),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 20),
            

            Row(
              children: <Widget>[
                Container(width: 50, height: 50, color: Colors.blue),
                Spacer(),
                Container(width: 50, height: 50, color: Colors.orange),
              ],
            ),
            
            SizedBox(height: 30),
            

            Text('5. Challenges:', 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            
            UserProfileCard(),
            
            SizedBox(height: 20),
            
            ProductListItem(),
          ],
        ),
      ),
    );
  }
  
  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

class UserProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                child: Text('A'),
                backgroundColor: Colors.blue,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'User Name',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '@username',
                      style: TextStyle(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          SizedBox(height: 16),
          
          // Bio text
          Text(
            'A short bio about the user goes here...',
            style: TextStyle(fontSize: 14),
          ),
          
          SizedBox(height: 16),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () {
                },
                child: Text('Follow'),
              ),
              ElevatedButton(
                onPressed: () {
                },
                child: Text('Message'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProductListItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            height: 100,
            child: Image.network(
              'https://via.placeholder.com/100', 
              fit: BoxFit.cover,
            
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[300],
                  child: Icon(Icons.image_not_supported),
                );
              },
            ),
          ),
          
          SizedBox(width: 16),
          
   
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Product Title',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'A brief description of the item...',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '\$99.99',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.green[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}