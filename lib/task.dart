
import 'package:flutter/material.dart';
import 'package:blurrycontainer/blurrycontainer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
void main(){
  runApp(Task());
}
class Task extends StatelessWidget {
   Task({super.key});
   final Uri linkedinURL = Uri.parse('https://www.linkedin.com/in/mahmoud-ayman-a77301344/');
   Future<void> _launchUrl(_url) async {
  if (!await launchUrl(_url)) {
    throw Exception('Could not launch $_url');
  }
}
  @override
   Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
            body: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage('assets/photos/Background Image.png'),
                     fit: BoxFit.cover
                    )

                  ) ,
                ),
                Center(
                  child: Container(
                    width: 370,
                    height:690 ,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3)
                      ),
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 20,
                        offset: Offset(0, 8)
                      ),
                    ]
                    ),
                    child:BlurryContainer(
                      padding: EdgeInsets.zero,
                      color:Color.fromARGB(55, 36, 49 , 58),
                      blur: 4,
                      child:Stack(
                        children: [
                          Container(
                            width:double.infinity,
                            height: 128,
                            color: Color(0x800d9488),
                          ),
                          Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 40, bottom: 15),
                                child: CircleAvatar(
                                  radius: 80,
                                  backgroundColor: Colors.white,
                                  child: CircleAvatar(
                                    radius: 75,
                                    foregroundImage: AssetImage('assets/photos/IMG_2138.JPG'),
                                                          
                                  ),
                                ),
                              ),
                              Text(
                                'Mhmoud Ayman Awad',
                                style: TextStyle(
                                  fontSize: 28,
                                  color: Colors.white,
                                  fontWeight:FontWeight.bold
                                ),
                              ),
                              Text(
                                'Flutter Developer',
                                style: TextStyle(
                                  fontSize: 28,
                                  color: Colors.white.withOpacity(0.8),
                                ),
                              ),
                              Text(
                                'Advanced Tecnology Company',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white.withOpacity(0.6),
                                  
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 18),
                                child: Divider(
                                   color: Color.fromARGB(255, 59, 91, 112),
                                endIndent: 20,
                                indent: 20,
                                thickness: 0.5,
                                ),
                              ),
                              ListTile(
                                dense: true,
                                leading: SvgPicture.asset(
                                  'assets/icons/Phone.svg',
                                  ),
                                title: Text('Phone',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.6),
                                  fontSize: 18,
                                
                                )
                                ),
                                subtitle: Text(
                                  '+201011077305',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                  ),
                                ),
                              ),
                              ListTile(
                                dense: true,
                                leading: SvgPicture.asset(
                                  'assets/icons/Email.svg',
                                  ),
                                title: Text('Email',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.6),
                                  fontSize: 18,
                                
                                )
                                ),
                                subtitle: Text(
                                  'mahmoudayman74737@gmail.com ',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              ListTile(
                                dense: true,
                                leading: SvgPicture.asset(
                                  'assets/icons/Overlay+Border.svg',
                                  ),
                                title: Text('Location',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.6),
                                  fontSize: 18,
                                
                                )
                                ),
                                subtitle: Text(
                                  'Egypt , Dakahlya , Dekernes',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                  ),
                                ),
                              ),
                               Padding(
                                padding: const EdgeInsets.symmetric(vertical: 18),
                                child: Divider(
                                   color: Color.fromARGB(255, 59, 91, 112),
                                endIndent: 20,
                                indent: 20,
                                thickness: 0.5,
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                spacing: 20,
                                children: [
                                  GestureDetector(
                                    onTap:(){ _launchUrl(linkedinURL);
                                    },
                                     child: Image.asset(
                                    'assets/icons/Link2.png',
                                    width: 50,)
                                    ),
                                  GestureDetector(
                                    onTap:(){ _launchUrl(linkedinURL);
                                    },
                                    child: Image.asset(
                                    'assets/icons/Link.png')
                                    ),
                                ],
                              )
                            ],
                          
                          ),
                        ],
                      )
                      ) ,
                  ),
                )
              ],
            ),
      ),

    );
  }
}
  
