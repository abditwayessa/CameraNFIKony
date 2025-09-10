import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:get/get.dart';

void main() {
  runApp(const Dashboard());
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          flexibleSpace:
          const Padding(
            padding: EdgeInsets.fromLTRB(0, 20, 0, 10),
            child: Column(
              children: [

                // Image.asset('assets/icons/ic_launcher.png', fit: BoxFit.cover,),
              ],
            ),
          ),
          title: const Column(
            children:[
              Text(
                "Chapa-G0",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontFamily: '',
                  letterSpacing: 20.0,
                ),
              ),
              Text(
                "First for to Chapa-Integration",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                    fontSize: 10,
                    letterSpacing: 6.0,
                    fontFamily: 'Lato'
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ],
          ),
          centerTitle: true,
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          toolbarHeight:MediaQuery.of(context).size.height * 0.18,
          shape: const ContinuousRectangleBorder(
            borderRadius: BorderRadius.only(
            ),
          ),
        ),
        body:  const MyWidget(),
        backgroundColor:   Colors.black,
      ),
    );

  }}


class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  _MyWidgetState createState() => _MyWidgetState();
}
class _MyWidgetState extends State<MyWidget> {
  bool _toggle = false;
  bool passwordVisible=true;
  bool _isTyping = false;
  final TextEditingController _controller = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _isTyping = _controller.text.isNotEmpty;
    });
  }
  @override
  Widget build(BuildContext context) {

    return Container(
      child: SingleChildScrollView(

        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(20, 40, 20, 0),
              child: TypewriterAnimatedTextKit(
                text: const ['Hello, Chapa-Go!', 'Welcome', 'We\'re thrilled to have you here!'],
                textStyle: const TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                ),
                speed: const Duration(milliseconds: 100),
                totalRepeatCount: 3,
                pause: const Duration(milliseconds: 300),
                displayFullTextOnTap: true,
                stopPauseOnTap: true,
              ),
            ),

            Container(
              margin: const EdgeInsets.fromLTRB(20, 50, 20, 20),
              width: MediaQuery.of(context).size.width * 0.9,
              constraints: const BoxConstraints(),
              child: TextField(
                controller: _controller,
                cursorColor: Colors.white,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
                decoration: InputDecoration(
                  hintText: 'username',
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: Icon(
                    Icons.person,
                    color: _isTyping ? Colors.white : Colors.grey,
                  ),
                  border: OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(20)
                  ),

                ),
              ),
            ),

            Container(
              margin: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              width: MediaQuery.of(context).size.width * 0.9,
              child: TextFormField(
                obscureText: passwordVisible,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: passwordController,
                cursorColor: Colors.orange,
                style: const TextStyle(
                  color: Colors.orange,
                  fontSize: 18,
                ),
                decoration: InputDecoration(
                  hintText: 'Password',
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.key),
                  suffixIcon: IconButton(
                    icon: Icon(passwordVisible ? Icons.visibility : Icons.visibility_off),
                    onPressed: () {
                      setState(
                            () {
                          passwordVisible = !passwordVisible;
                        },
                      );
                    },
                  ),
                  border: OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(20)
                  ),

                ),
                validator: (value) {
                  if (value!.isEmpty ) {
                    return 'Please enter password!';
                  }else if(!RegExp(r'^.{8,32}$').hasMatch(value)){
                    return 'Minimum password length is 8.';
                  }else{
                    return null;
                  }
                },
              ),
            ),

            // width: MediaQuery.of(context).size.width,
            // margin: const EdgeInsets.fromLTRB(20, 20, 0, 0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  margin: const EdgeInsets.only(left: 10),
                  child: ElevatedButton.icon(
                    onPressed: () {

                    },
                    icon: const Icon(Icons.lock, color: Colors.grey, size: 25,),
                    label: const Text("Forgot Password", style: TextStyle(color:Colors.white)),
                    style:
                    ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.black,
                        elevation: 0,
                        textStyle:
                        const TextStyle(
                          fontFamily: 'Arial',
                          fontSize: 12,
                        )
                    ),
                  ),
                ),
                const Spacer(),
                const Text('Remember Me', style: TextStyle(color:Colors.white)),
                Container(
                  margin: const EdgeInsets.fromLTRB(0, 0, 20, 0),
                  child:  Switch(
                    value: _toggle,
                    onChanged: (bool value) {
                      setState(() {
                        _toggle = value;
                      });
                    },

                    activeColor: Colors.white,
                    inactiveTrackColor: Colors.grey,
                    inactiveThumbColor: Colors.black,
                    activeTrackColor: Colors.deepOrange,

                    activeThumbImage: const AssetImage('assets/images/off.png'),
                  ),
                ),
              ],
            ),


            Container(
              margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child:  TextButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                          const Dashboard()));
                },
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.white,
                  fixedSize:  Size(MediaQuery.of(context).size.width * 0.9, MediaQuery.of(context).size.height * 0.08,),
                ),
                child: const Text(
                    'Login',
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 18
                    )
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: OutlinedButton(
                onPressed: () {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (context) =>  Signup()),
                  // );
                },
                style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: Colors.deepOrange,
                      width: 2.0,
                    ),
                    fixedSize: Size(
                      MediaQuery.of(context).size.width * 0.9,
                      MediaQuery.of(context).size.height * 0.08,
                    ),
                    backgroundColor: Colors.deepOrange
                ),
                child: const Text(
                  'Sign Up',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            // Container(
            //   margin: EdgeInsets.fromLTRB(20, 20, 20, 0),
            //   child: Theme(
            //     data: Theme.of(context).copyWith(
            //       canvasColor: Colors.black,
            //
            //     ),
            //     child: BottomNavigationBar(
            //       selectedIconTheme: IconThemeData(color: Colors.cyan),
            //       unselectedIconTheme: IconThemeData(color: Colors .white),
            //       selectedItemColor: Colors.cyan,
            //       unselectedItemColor: Colors.white,
            //       selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            //       unselectedLabelStyle: TextStyle(fontWeight: FontWeight.normal, color: Colors.white),
            //       items: const [
            //         BottomNavigationBarItem(
            //           icon: Icon(Icons.location_on),
            //           label: 'Locate Us',
            //         ),
            //         BottomNavigationBarItem(
            //           icon: Icon(Icons.group_add),
            //           label: 'Register/Activate',
            //         ),
            //         BottomNavigationBarItem(
            //           icon: Icon(Icons.call),
            //           label: 'Support',
            //         ),
            //       ],
            //
            //       onTap: (index) {
            //         // Handle the navigation logic here
            //       },
            //     ),
            //   ),
            // ),
          ],

        ),
      ),
    );
  }
}

