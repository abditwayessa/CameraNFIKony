import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          flexibleSpace: const Padding(
            padding: EdgeInsets.fromLTRB(0, 5, 0, 10),
          ),
          title: const Column(
            children: [
              Text('Chapa - Go',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.black,
                      letterSpacing: 10.0,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      height: 2,
                      fontFamily: 'Lato')),
              Text(
                "Integration with Chapa Payment Gateway",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                    fontSize: 15,
                    fontFamily: 'Lato'),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ],
          ),
          centerTitle: true,
          automaticallyImplyLeading: false,
          toolbarHeight: MediaQuery.of(context).size.height * 0.15,
          shape: const ContinuousRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(10.0),
            ),
          ),
          backgroundColor: const Color(0xff7dc242),
        ),
        backgroundColor: Colors.black,
        body: const ChapaInit(),
      ),
    );
  }

}



class ChapaInit extends StatefulWidget {
  const ChapaInit({Key? key}) : super(key: key);

  @override
  _ChapaInitState createState() => _ChapaInitState();
}
void openURL(String urlString) async {
  final Uri url = Uri.parse(urlString);
  if (await canLaunchUrl(url)) {
    await launchUrl(url);
  } else {
    throw 'Could not launch $url';
  }
}
class _ChapaInitState extends State<ChapaInit> {
  late Timer _timer;
  String _status = 'Checking...';
  Future<void> acceptPayment(BuildContext context) async {
    print("Chapa Called...");
    var headers = {
      'Authorization': "Bearer CHASECK_TEST-abcdefg1212121212",
      'Content-Type': "application/json"
    };
    var request = http.Request('POST', Uri.parse('https://api.chapa.co/v1/transaction/initialize'));
    request.body = json.encode({
      "amount": "10",
      "currency": "ETB",
      "email": "abebech_bekele@gmail.com",
      "first_name": "Bilen",
      "last_name": "Gizachew",
      "phone_number": "0912345678",
      "tx_ref": "chewatatest-66698",
      "callback_url": "https://webhook.site/077164d6-29cb-40df-ba29-8a00e59a7e60",
      "return_url": "https://www.google.com/",
      "customization[title]": "Payment for my favourite merchant",
      "customization[description]": "I love online payments",
      "meta[hide_receipt]": "true"
    });
    request.headers.addAll(headers);
    http.StreamedResponse response = await request.send();
    if (response.statusCode == 200) {
      // print(await response.stream.bytesToString());
      String? data1 = await response.stream.bytesToString();
      Map<String, dynamic> decodedResponse = jsonDecode(data1);
      String checkoutUrl = decodedResponse['data']['checkout_url'];
      print(checkoutUrl);
      openURL(checkoutUrl);
    }
    else {
      print(response.reasonPhrase);
      print(response.statusCode);
    }
  }

  // void verifyPayment() async{
  //   String feedbackTitle = "";
  //   String feedback ="";
  //   String responseCode ="";
  //   var headers = {
  //     'Authorization': 'Bearer CHASECK_TEST-abcdefg1212121212'
  //   };
  //   var request = http.Request('GET', Uri.parse('https://api.chapa.co/v1/transaction/verify/chewatatest-6669'));
  //   request.body = '''''';
  //   request.headers.addAll(headers);
  //
  //   http.StreamedResponse response = await request.send();
  //
  //   if (response.statusCode == 200) {
  //     feedbackTitle = "Verify Transaction";
  //     feedback = response.stream.bytesToString().toString();
  //     responseCode = response.statusCode.toString();
  //     print(await response.stream.bytesToString());
  //   }
  //   else {
  //     feedbackTitle = "Verify Transaction";
  //     feedback = response.reasonPhrase.toString();
  //     responseCode = response.statusCode.toString();
  //     print(response.reasonPhrase);
  //   }
  //   final snackBar = SnackBar(
  //     content: Text(
  //       '$feedbackTitle\n$feedback',
  //       style: const TextStyle(
  //         color: Colors.white,
  //         fontSize: 13,
  //         fontFamily: "Arial",
  //         height: 3,
  //       ),
  //     ),
  //     backgroundColor: responseCode == "400"? Colors.redAccent : Colors.green,
  //     behavior: SnackBarBehavior.floating,
  //     margin: EdgeInsets.all(20),
  //     elevation: 30,
  //     dismissDirection: null,
  //     action: SnackBarAction(
  //       label: 'Dismiss',
  //       onPressed: () {},
  //     ),
  //   );
  //   ScaffoldMessenger.of(context).showSnackBar(snackBar);
  //
  // }

  @override
  void initState() {
    super.initState();
    _startChecking();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _startChecking() {
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) async {
      bool hasInternet = await _checkInternetAccess();
      setState(() {
        _status = hasInternet ? 'There is internet access' : 'Internet is disconnected';
      });
    });
  }

  Future<bool> _checkInternetAccess() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: _status == 'There is internet access'
          ? Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/icons/chapa.jpeg',
                  height: 120,
                ),
              ),
              const SizedBox(
                height: 25,
                width: 25,
              ),
              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/icons/chapa.jpeg',
                  height: 120,
                ),
              ),
            ],
          ),
          Row(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(100, 30, 0, 0),
              ),
              Container(
                alignment: Alignment.center,
                child: const Text(
                  'Platinium ',
                  style: TextStyle(
                    fontSize: 15,
                    letterSpacing: 3,
                    fontFamily: "Arial",
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(
                height: 25,
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(70, 20, 0, 0),
              ),
              Container(
                alignment: Alignment.center,
                child: const Text(
                  'Golden',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(110, 30, 0, 0),
              ),
              Container(
                alignment: Alignment.center,
                child: const Text(
                  '1000 ETB',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(
                height: 25,
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(100, 20, 0, 0),
              ),
              Container(
                alignment: Alignment.center,
                child: const Text(
                  '100 ETB',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [

              const Padding(
                padding: EdgeInsets.fromLTRB(100, 30, 0, 0),
              ),
              Container(
                alignment: Alignment.center,
                child: SizedBox(
                  width: 100,
                  height: 40,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        side: BorderSide(
                          color: Color.fromRGBO(125, 196, 0, 1),
                          width: 5,
                        ),
                      ),
                      backgroundColor: const Color(0xff7dc242),
                    ),
                    onPressed: () {
                      acceptPayment(context);
                    },
                    child: const Text(
                      'Pay',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 25,
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(40, 30, 0, 0),
              ),
              Container(
                alignment: Alignment.center,
                child: SizedBox(
                  width: 100,
                  height: 40,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        side: BorderSide(
                          color: Color.fromRGBO(125, 196, 0, 1),
                          width: 5,
                        ),
                      ),
                      backgroundColor: const Color(0xff7dc242),
                    ),
                    onPressed: () {
                      acceptPayment(context);
                    },
                    child: const Text(
                      'Pay',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      )
          : Center(
        child:Container(
          alignment: Alignment.center,
          child:  Center(
            child: Image.asset(
              "assets/images/internet_error.gif",
              scale: 1.5,

            ),
          ),
        ),
      ),
    );

  }
}
