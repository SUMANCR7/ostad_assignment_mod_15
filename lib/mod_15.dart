import 'package:flutter/material.dart';

class Module_15 extends StatefulWidget {
  const Module_15({super.key});

  @override
  State<Module_15> createState() => _Module_15State();
}

class _Module_15State extends State<Module_15> {

  ////----------------Custom Dialog------------------////
  void showAlertDialog(){
    showDialog(
        barrierDismissible: false,
        context: context, builder: (context)=> AlertDialog(
      title: Text('Contact Information',style: TextStyle(fontSize: 30,fontWeight: .bold,color: Colors.indigo.shade900),),

      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.mail),
              SizedBox(width: 4,),
              RichText(text: TextSpan(
                text: 'Email: ',style: TextStyle(fontSize: 18,color: Colors.black,fontWeight: .bold),
                children: [
                  TextSpan(
                    text: 'john.doe@example.com',style: TextStyle(fontSize: 18, color: Colors.black,fontWeight: .w400)
                  )
                ]
              )
              )
            ],
          ),
          SizedBox(height: 8,),

          Row(
            children: [
              Icon(Icons.phone),
              SizedBox(width: 4,),
              RichText(text: TextSpan(
                  text: 'Phone: ',style: TextStyle(fontSize: 18,color: Colors.black,fontWeight: .bold),
                  children: [
                    TextSpan(
                        text: '+1234567890',style: TextStyle(fontSize: 18, color: Colors.black,fontWeight: .w400)
                    )
                  ]
              ))
            ],
          )
        ],
      ),
      
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ElevatedButton(
                onPressed: (){
                  Navigator.pop(context);
                }, child: Text('Cancel',style: TextStyle(fontSize: 17),),style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6))
            ),),
            SizedBox(width: 9,),

            ElevatedButton(
                onPressed: (){
                  Navigator.pop(context);
                }, child: Text('Close',style: TextStyle(fontSize: 17),),style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6))
            ),),


          ],
        )
      ],
      
    ));
  }
  
  @override
  Widget build(BuildContext context) {

    //-----------------------Scaffold-----------------------------//
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(

      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
         Card(
           child: Padding(
             padding: const EdgeInsetsGeometry.only(top: 20),
             child: Column(
               //------------DP & Info--------------------------------//
               children: [
                 CircleAvatar(
                   radius: 60,
                   backgroundImage: NetworkImage('https://static.vecteezy.com/system/resources/previews/033/129/417/non_2x/a-business-man-stands-against-white-background-with-his-arms-crossed-ai-generative-photo.jpg'),
                 ),
                 SizedBox(height: 10,),
                 Text('John Doe', style: TextStyle(fontSize: 25,fontWeight: .bold),),
                 SizedBox(height: 7,),
                 Text('Flutter Developer',style: TextStyle(fontSize: 18,color: Colors.grey),),
                 SizedBox(height: 12,),
                 Text('Passionate about creating user-friendly and engaging digital experiences.',style: TextStyle(fontSize: 16,color: Colors.black54,fontWeight: .w500), textAlign:TextAlign.center,),
               Divider(
                 color: Colors.grey.shade400,
                 thickness: 1,
                 indent: 20,
                 endIndent: 20,
                 height: 20,
               ),

                 SizedBox(height: 6,),

                 Padding(
                   padding: const EdgeInsetsGeometry.only(left: 40),
                   child: Row(

                     children: [
                       Icon(Icons.mail,color: Colors.black,),
                       SizedBox(width: 5,),
                       Text('john.doe@example.com',style: TextStyle(color: Colors.black54,fontSize: 14),),
                     ],
                   ),
                 ),
                 SizedBox(height: 5,),
                 Padding(
                   padding: const EdgeInsetsGeometry.only(left: 40),
                   child: Row(
                     children: [
                       Icon(Icons.phone),
                       SizedBox(width: 5,),
                       Text('+1234567890',style: TextStyle(color: Colors.black54,fontSize: 14),),
                     ],
                   ),
                 ),

                 SizedBox(height: 8,),

                 Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [

                     SizedBox(
                       width: 150,

                       //--------------------Follow & Message button------------------------//
                       child: ElevatedButton(
                         onPressed: (){
                           //---------------SnackBar--------------------//
                           ScaffoldMessenger.of(context).showSnackBar(
                             SnackBar(content: Center(child: Text('Successfully Followed!',style: TextStyle(fontSize: 20),)),
                               duration: Duration(seconds: 2),)
                           );
                         }, child: Text('Follow',style: TextStyle(fontSize: 15),),
                         style: ElevatedButton.styleFrom(
                         backgroundColor: Colors.indigo.shade900,
                         foregroundColor: Colors.white,
                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7))
                       ),),
                     ),

                     SizedBox(width: 10,),

                     SizedBox(
                       width: 150,
                       child: ElevatedButton(onPressed: (){
                         showAlertDialog();
                       }, child: Text('Message',style: TextStyle(fontSize: 15),),
                       style: ElevatedButton.styleFrom(
                         foregroundColor: Colors.black,
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(7),

                         ),side: BorderSide(color: Colors.black12),
                       ) ,
                       ),
                     ),
                   ],
                 ),
                 SizedBox(height: 15,),

               ],


             ),
           ),
         ),

          SizedBox(height: 20,),

         //---------Divider--------Interset-------------Divider----------------------//

         Column(
           children: [
             Row(
               children: [
                 Expanded(
                   child: Divider(
                     color: Colors.grey.shade400,
                     thickness: 1,
                     indent: 10,
                     endIndent: 10,
                     height: 20,
                   ),
                 ),
                 Text('Interests',style: TextStyle(fontSize: 19,fontWeight: .w600),),
                 Expanded(
                   child: Divider(
                     color: Colors.grey.shade400,
                     thickness: 1,
                     indent: 10,
                     endIndent: 10,
                     height: 20,
                   ),
                 ),

               ],
             ),

           ],
         ),

          SizedBox(height: 10,),

          ////------------------Travel Section----------------------------------------------//

          Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,

                children: [

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(7),
                              child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10.0),
                                  child: Image.network('https://images.unsplash.com/photo-1603477849227-705c424d1d80?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8dHJvcGljYWwlMjBiZWFjaHxlbnwwfHwwfHx8MA%3D%3D',height: 100,width: 400,fit: BoxFit.cover,)
                              ),
                            ),
                          Padding(
                            padding: const EdgeInsetsGeometry.only(left: 15),
                            child: Text('Travel',style: TextStyle(fontSize: 17,fontWeight: .bold),),
                          ),
                            SizedBox(height: 5,),
                            Padding(
                              padding: const EdgeInsetsGeometry.only(left: 15),
                              child: Text('Exploring new places around the world',style: TextStyle(color: Colors.grey.shade700),),
                            ),

                            SizedBox(
                              height: 50,
                              width: double.infinity,
                              child: Padding(
                                padding: const EdgeInsets.all(7),
                                child: ElevatedButton(onPressed: (){}, child: Text('View More',style: TextStyle(fontWeight: .bold),),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey.shade300,
                                  foregroundColor: Colors.blue.shade900,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                ),
                                ),
                              ),
                            ),
                            SizedBox(height: 6,),
                          ],
                        ),

                      ),
                    ),
                  ),

                  //------------------Photography Section---------------------------------//

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(7),
                              child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10.0),
                                  child: Image.network('https://c4.wallpaperflare.com/wallpaper/271/141/188/5bd268995e612-wallpaper-preview.jpg',height: 100,width: 400,fit: BoxFit.cover,)
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsetsGeometry.only(left: 15),
                              child: Text('Photography',style: TextStyle(fontSize: 17,fontWeight: .bold),),
                            ),
                            SizedBox(height: 5,),
                            Padding(
                              padding: const EdgeInsetsGeometry.only(left: 15),
                              child: Text('Capturing moments through the lens',style: TextStyle(color: Colors.grey.shade700),),
                            ),

                            SizedBox(
                              height: 50,
                              width: double.infinity,
                              child: Padding(
                                padding: const EdgeInsets.all(7),
                                child: ElevatedButton(onPressed: (){}, child: Text('View More',style: TextStyle(fontWeight: .bold),),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.grey.shade300,
                                    foregroundColor: Colors.blue.shade900,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 6,),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          )

        ],
      )

      );

  }
}
