import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

class HelpPage extends StatelessWidget {
  HelpPage({super.key});

  final List<Map<String, String>> videoList = [
    {
      "thumbnail": "https://img.youtube.com/vi/D7jpuKV3n78/0.jpg",
      "url": "https://www.youtube.com/watch?v=D7jpuKV3n78",
      "title": "Pay less and hire more with Workex"
    },
    {
      "thumbnail": "https://img.youtube.com/vi/broihx3mj7E/1.jpg",
      "url": "https://www.youtube.com/watch?v=broihx3mj7E",
      "title": "Recruiter rewards program(referral)"
    },
    // Add more videos here
  ];

  Future<void> _launchVideo(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      print("Could not launch the URL");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: kWhiteColor),
        backgroundColor: kBlueColor,
        title: const Text(
          'Help',
          style: TextStyle(
            color: kWhiteColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Menu options
            InkWell(
              onTap: () async {
                final Uri faqUri = Uri.parse("https://workex.jobs/app-faq");

                if (await canLaunchUrl(faqUri)) {
                  await launchUrl(faqUri, mode: LaunchMode.externalApplication);
                  Utils.showToastMessage(message: 'FAQs');
                  print('launch');
                } else {
                  Utils.showToastMessage(message: 'Could not open FAQs page');
                }
              },
              child: Container(
                width: double.infinity, // Ensures full row is tappable
                padding: const EdgeInsets.only(
                    left: 25.0, right: 10, top: 10, bottom: 5),
                child: const Row(children: [
                  Text(
                    "FAQs",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Spacer(),
                  Icon(Icons.chevron_right),
                ]),
              ),
            ),
            const Divider(),
            InkWell(
              onTap: () async {
                final Uri faqUri = Uri.parse("https://panel.workex.jobs/tnc");

                if (await canLaunchUrl(faqUri)) {
                  await launchUrl(faqUri, mode: LaunchMode.externalApplication);
                  Utils.showToastMessage(message: 'Legal Terms & Conditions');
                  print('launch');
                } else {
                  Utils.showToastMessage(
                      message: 'Could not open Terms & Conditions page');
                }
              },
              child: Container(
                padding: const EdgeInsets.only(
                    left: 25.0, right: 10, top: 5, bottom: 5),
                child: const Row(children: [
                  Text(
                    "Legal Terms & Conditions",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Spacer(),
                  Icon(Icons.chevron_right),
                ]),
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Help description
                  const Text(
                    "Have Queries? Reach out to us and we would be happy to help you out",
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 16),

                  // Email card
                  emailCard(),
                  const SizedBox(height: 20),

                  // Email text
                  const Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: "You can also email us at "),
                        TextSpan(
                          text: "help@workex.xyz",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "We will get back to you in 24 hours.",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),

                  // Promo card
                  Container(
                    padding: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const ListTile(
                          leading: CircleAvatar(
                            backgroundImage:
                                NetworkImage("https://storage.googleapis.com/workexjobs_website/compressedv2/home/remote_hire.png"),
                            radius: 25, // Replace with actual image
                          ),
                          title: Text(
                            "See how Workex works",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Color(0xFF38486A),
                            ),
                          ),
                          subtitle: Text(
                            "Know everything you'll need for attendance and payroll",
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ),
                        videoPreviewCard(),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  void launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'support@workex.xyz',
      // query: Uri.encodeFull('subject= &body= '),
    );

    try {
      if (!await launchUrl(emailUri, mode: LaunchMode.externalApplication)) {
        throw 'Could not launch';
      }
    } catch (e) {
      print("Launch failed: $e");

      // Optional fallback using Gmail URL intent directly (some devices need this)
      final Uri gmailFallback = Uri.parse(
        "https://mail.google.com/mail/?view=cm&to=support@workex.xyz",
      );

      if (await canLaunchUrl(gmailFallback)) {
        await launchUrl(gmailFallback, mode: LaunchMode.externalApplication);
      } else {
        Utils.showToastMessage(message: 'Oops! Could not open any email app.');
      }
    }
  }

  Widget emailCard() {
    return GestureDetector(
      onTap: launchEmail,
      child: Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.deepPurpleAccent,
                child: Icon(Icons.alternate_email, color: Colors.white),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Email Us", style: TextStyle(fontSize: 18)),
                    SizedBox(height: 4),
                    Text(
                      "Drop us a message. [Average response time 7–8 minutes]",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget videoPreviewCard() {
    return SizedBox(
      height: 200, // Adjust the height as needed
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: videoList.length,
        itemBuilder: (context, index) {
          final video = videoList[index];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 5),
            padding: const EdgeInsets.symmetric(horizontal: 2),
            width: 180,
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(6)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => _launchVideo(video['url']!),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(6)),
                    child: Image.network(
                      video['thumbnail']!, // Display thumbnail image
                      width: 180, // Adjust the width as needed
                      height: 100, // Adjust the height as needed
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  video['title']!,
                  style: const TextStyle(color: Color(0xFF38486A),
                      fontSize: 13, overflow: TextOverflow.clip),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
