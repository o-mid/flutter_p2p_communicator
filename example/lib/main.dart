import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:p2p_communicator_test/bindings/global_bindings.dart';
import 'package:p2p_communicator_test/pages/home/bindings/home_binding.dart';
import 'package:p2p_communicator_test/pages/home/views/home_view.dart';
import 'package:uni_links/uni_links.dart';

void main() {
  runApp(
    GetMaterialApp(
      title: 'Flutter P2P Communicator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      locale: const Locale("en", "EN"),
      fallbackLocale: const Locale(
        'en',
        'EN',
      ),
      builder: (context, child) => Container(child: child),
      initialBinding: GlobalBindings(),
      initialRoute: "/Main",
      getPages: [
        GetPage(
          name: "/Main",
          page: () => const HomeView(),
          binding: HomeBinding(),
        )
      ],
    ),
  );
  initUniLinks();
}

Future<void> initUniLinks() async {
  // REQUEST a signature from the wallet app, then read signature and coreID
  // from the returned link. Sample values from the original example were removed.
  // Platform messages may fail, so we use a try/catch PlatformException.
  try {
    final initialLink = await getInitialLink();
    if (initialLink != null) {
      handleLink(initialLink);
    }
    linkStream.listen(
      ((String? rLink) {
        if (rLink != null) {
          handleLink(rLink);
        }
      }),
      onError: (err) {
        // Handle exception by warning the user their action did not succeed
      },
    );
    // Parse the link and warn the user, if it is not correct,
    // but keep in mind it could be `null`.
  } catch (e) {
    // Handle exception by warning the user their action did not succeed
    // return?
  }
}

handleLink(String link) {
  // Do not print the signature from the callback link.
}
