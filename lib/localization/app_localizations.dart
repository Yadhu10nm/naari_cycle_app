import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const _localizedValues = {
    'en': {
      'app_name': 'Naari Cycle',
      'tagline': 'Because Every Cycle Matters',
      'get_started': 'Get Started',
      'next': 'Next',
      'save': 'Save',
      'loading': 'Loading...',
      'language_select': 'Select Language',
      'name_entry': 'What is your name?',
      'name_hint': 'Enter your name',
      'period_setup': 'Period Setup',
      'last_period_date': 'Last Period Date',
      'cycle_length': 'Cycle Length',
      'days': 'days',
      // Tabs
      'home': 'Home',
      'tracker': 'Tracker',
      'insights': 'Insights',
      'penny': 'Penny',
      'care': 'Care',
      // Home
      'good_morning': 'Good Morning',
      'good_afternoon': 'Good Afternoon',
      'good_evening': 'Good Evening',
      'cycle_day': 'Cycle Day',
      'expected_date': 'Expected Date',
      'on_period': 'On Period',
      'expected_soon': 'Expected Soon',
      'cycle_delayed': 'Cycle Delayed',
      'cycle_regular': 'Cycle Regular',
      'overdue': 'days overdue',
      'what_we_noticed': 'What We Noticed',
      'disclaimer':
          'Disclaimer: This app is for informational purposes and not a substitute for professional medical advice.',
      // Tracker
      'daily_log': 'Daily Quick Log',
      'calendar': 'Period Calendar',
      'period_started': 'Period Started?',
      'yes': 'Yes',
      'no': 'No',
      'flow': 'Flow Intensity',
      'light': 'Light',
      'medium': 'Medium',
      'heavy': 'Heavy',
      'pain_level': 'Pain Level',
      'mood': 'Mood',
      'energy': 'Energy',
      'symptoms': 'Symptoms',
      'follow_up': 'Smart Follow-up',
      'notes': 'Add More Details',
      'weekly_checkin': 'Weekly Check-in',
      'log_saved': 'Log saved successfully!',
      // Penny Responses
      'penny_greeting': 'Hi {name}, I\'m Penny. How are you feeling today?',
      'penny_status_on': 'You are currently on your period.',
      'penny_status_delayed': 'Your cycle is delayed by {days} days.',
      'penny_status_soon': 'Your period is expected soon.',
      'penny_status_regular': 'Your cycle seems regular.',
      // Situation responses (keys used in penny_service)
      'resp_delayed':
          'A delayed period can be due to stress, changes in diet, or sleep. Some girls find it helpful to track these changes for a few more days. Consider consulting if it exceeds 7 days.',
      'resp_anxious':
          'It\'s natural to feel anxious. Gentle movement or deep breathing might be linked to feeling calmer. I\'m here to listen.',
      'resp_food':
          'Your body might need extra iron or hydration now. Leafy greens or iron-rich foods may help support your energy levels.',
      'resp_sleep':
          'Rest is very important. Quality sleep can sometimes affect how you feel during your cycle. Try to rest more today.',
      'resp_stress':
          'High stress can sometimes affect your cycle length. Finding small ways to relax may help support your balance.',
      'resp_lifestyle':
          'Routine changes can sometimes impact your body. Staying hydrated and maintainting a regular schedule might be helpful.',
      'resp_pain':
          'Period cramps can be uncomfortable. A warm water bag or gentle stretches some girls find helpful. This is not a diagnosis.',
      'resp_symptoms':
          'Bloating or nausea can happen due to hormonal shifts. Small, frequent meals and hydration may help support you.',
      'resp_doctor':
          'If you notice severe pain or unusual patterns, you might consider consulting a gynecologist for professional guidance.',
      'resp_default':
          'I understand. Tracking your symptoms daily may help us find patterns. Is there anything else you want to talk about?',
      // Care
      'care_summary': 'Your Care Summary',
      'consultation_tips': 'Consultation Support',
      'when_to_seek_help': 'When to Seek Help',
      'share_summary': 'Share Summary',
      'summary_copied': 'Summary copied to clipboard',
    },
    'hi': {
      'app_name': 'नारी साइकिल (Naari Cycle)',
      'tagline': 'क्योंकि हर साइकिल मायने रखती है',
      'get_started': 'शुरू करें',
      'next': 'आगे',
      'save': 'सहेजें',
      'loading': 'लोड हो रहा है...',
      'language_select': 'भाषा चुनें',
      'name_entry': 'आपका नाम क्या है?',
      'name_hint': 'अपना नाम दर्ज करें',
      'period_setup': 'पीरियड सेटअप',
      'last_period_date': 'पिछले पीरियड की तारीख',
      'cycle_length': 'साइकिल की अवधि',
      'days': 'दिन',
      'home': 'होम',
      'tracker': 'ट्रैकर',
      'insights': 'इनसाइट्स',
      'penny': 'पेनी',
      'care': 'देखभाल',
      'good_morning': 'शुभ प्रभात',
      'good_afternoon': 'शुभ दोपहर',
      'good_evening': 'शुभ संध्या',
      'cycle_day': 'साइकिल का दिन',
      'expected_date': 'अपेक्षित तारीख',
      'on_period': 'पीरियड पर',
      'expected_soon': 'जल्द ही अपेक्षित',
      'cycle_delayed': 'साइकिल में देरी',
      'cycle_regular': 'साइकिल नियमित',
      'overdue': 'दिन की देरी',
      'what_we_noticed': 'हमने क्या देखा',
      'disclaimer':
          'अस्वीकरण: यह ऐप केवल जानकारी के लिए है और पेशेवर चिकित्सा सलाह का विकल्प नहीं है।',
      'daily_log': 'दैनिक लॉग',
      'calendar': 'पीरियड कैलेंडर',
      'period_started': 'पीरियड शुरू हुआ?',
      'yes': 'हाँ',
      'no': 'नहीं',
      'flow': 'प्रवाह की तीव्रता',
      'light': 'हल्का',
      'medium': 'मध्यम',
      'heavy': 'भारी',
      'pain_level': 'दर्द का स्तर',
      'mood': 'मूड',
      'energy': 'ऊर्जा',
      'symptoms': 'लक्षण',
      'follow_up': 'स्मार्ट फॉलो-अप',
      'notes': 'अधिक विवरण जोड़ें',
      'weekly_checkin': 'साप्ताहिक चेक-इन',
      'log_saved': 'लॉग सफलतापूर्वक सहेजा गया!',
      'penny_greeting':
          'नमस्ते {name}, मैं पेनी हूँ। आज आप कैसा महसूस कर रही हैं?',
      'penny_status_on': 'अभी आपका पीरियड चल रहा है।',
      'penny_status_delayed': 'आपकी साइकिल में {days} दिन की देरी है।',
      'penny_status_soon': 'आपका पीरियड जल्द ही शुरू होने की उम्मीद है।',
      'penny_status_regular': 'आपकी साइकिल नियमित लग रही है।',
      'resp_delayed':
          'पीरियड में देरी तनाव, आहार में बदलाव या नींद की कमी के कारण हो सकती है। कुछ लड़कियां इन बदलावों को कुछ और दिनों तक ट्रैक करना मददगार मानती हैं। यदि यह 7 दिनों से अधिक हो जाए तो परामर्श लेने पर विचार करें।',
      'resp_anxious':
          'चिंतित महसूस करना स्वाभाविक है। हल्का टहलना या गहरी साँस लेना शांत महसूस करने से जुड़ा हो सकता है। मैं सुनने के लिए यहाँ हूँ।',
      'resp_food':
          'आपके शरीर को अभी अतिरिक्त आयरन या हाइड्रेशन की आवश्यकता हो सकती है। पत्तेदार सब्जियां या आयरन से भरपूर खाद्य पदार्थ आपके ऊर्जा स्तर को बनाए रखने में मदद कर सकते हैं।',
      'resp_sleep':
          'आराम बहुत महत्वपूर्ण है। गुणवत्तापूर्ण नींद कभी-कभी आपके साइकिल के दौरान आपके महसूस करने के तरीके को प्रभावित कर सकती है। आज अधिक आराम करने की कोशिश करें।',
      'resp_stress':
          'अधिक तनाव कभी-कभी आपकी साइकिल की अवधि को प्रभावित कर सकता है। आराम करने के छोटे तरीके खोजना आपके संतुलन को बनाए रखने में मदद कर सकता है।',
      'resp_lifestyle':
          'दिनचर्या में बदलाव कभी-कभी आपके शरीर को प्रभावित कर सकते हैं। हाइड्रेटेड रहना और नियमित शेड्यूल बनाए रखना मददगार हो सकता है।',
      'resp_pain':
          'पीरियड का दर्द असहज हो सकता है। गर्म पानी की थैली या हल्का स्ट्रेच कुछ लड़कियों को मददगार लगता है। यह कोई निदान नहीं है।',
      'resp_symptoms':
          'हार्मोनल बदलाव के कारण पेट फूलना या मतली हो सकती है। थोड़ा-थोड़ा, बार-बार भोजन और हाइड्रेशन आपको सहारा देने में मदद कर सकता है।',
      'resp_doctor':
          'यदि आप गंभीर दर्द या असामान्य पैटर्न देखती हैं, तो आप पेशेवर मार्गदर्शन के लिए स्त्री रोग विशेषज्ञ से परामर्श करने पर विचार कर सकती हैं।',
      'resp_default':
          'मैं समझती हूँ। अपने लक्षणों को रोजाना ट्रैक करने से हमें पैटर्न खोजने में मदद मिल सकती है। क्या आप किसी और चीज़ के बारे में बात करना चाहती हैं?',
      'care_summary': 'आपकी देखभाल का सारांश',
      'consultation_tips': 'परामर्श सहायता',
      'when_to_seek_help': 'कब मदद लें',
      'share_summary': 'सारांश साझा करें',
      'summary_copied': 'सारांश क्लिपबोर्ड पर कॉपी किया गया',
    },
    'ml': {
      'app_name': 'നാരി സൈക്കിൾ (Naari Cycle)',
      'tagline': 'ഓരോ സൈക്കിളും പ്രധാനപ്പെട്ടതാണ്',
      'get_started': 'ആരംഭിക്കുക',
      'next': 'അടുത്തത്',
      'save': 'സേവ് ചെയ്യുക',
      'loading': 'ലോഡ് ചെയ്യുന്നു...',
      'language_select': 'ഭാഷ തിരഞ്ഞെടുക്കുക',
      'name_entry': 'നിങ്ങളുടെ പേരെന്താണ്?',
      'name_hint': 'പേര് നൽകുക',
      'period_setup': 'പിരിയഡ് ക്രമീകരണം',
      'last_period_date': 'അവസാന പിരിയഡ് തീയതി',
      'cycle_length': 'സൈക്കിൾ ദൈർഘ്യം',
      'days': 'ദിവസങ്ങൾ',
      'home': 'ഹോം',
      'tracker': 'ട്രാക്കർ',
      'insights': 'ഇൻസൈറ്റുകൾ',
      'penny': 'പെന്നി',
      'care': 'കെയർ',
      'good_morning': 'സുപ്രഭാതം',
      'good_afternoon': 'ശുഭ ഉച്ചനേരം',
      'good_evening': 'ശുഭ സായാഹ്നം',
      'cycle_day': 'സൈക്കിൾ ദിവസം',
      'expected_date': 'പ്രതീക്ഷിക്കുന്ന തീയതി',
      'on_period': 'ആർത്തവ സമയത്താണ്',
      'expected_soon': 'ഉടൻ പ്രതീക്ഷിക്കുന്നു',
      'cycle_delayed': 'വൈകുന്നു',
      'cycle_regular': 'ക്രമമായ സൈക്കിൾ',
      'overdue': 'ദിവസം വൈകി',
      'what_we_noticed': 'ഞങ്ങൾ ശ്രദ്ധിച്ചത്',
      'disclaimer':
          'ശ്രദ്ധിക്കുക: ഈ ആപ്പ് വിവരങ്ങൾക്കായി മാത്രമുള്ളതാണ്, വിദഗ്ദ്ധ ചികിത്സാ ഉപദേശത്തിന് പകരമല്ല.',
      'daily_log': 'ദിവസേനയുള്ള വിവരങ്ങൾ',
      'calendar': 'കലണ്ടർ',
      'period_started': 'പിരിയഡ് തുടങ്ങിയോ?',
      'yes': 'അതെ',
      'no': 'അല്ല',
      'flow': 'ഒഴുക്കിന്റെ അളവ്',
      'light': 'കുറവ്',
      'medium': 'ഇടത്തരം',
      'heavy': 'കൂടുതൽ',
      'pain_level': 'വേദനയുടെ അളവ്',
      'mood': 'മാനസികാവസ്ഥ',
      'energy': 'ഊർജ്ജനില',
      'symptoms': 'ലക്ഷണങ്ങൾ',
      'follow_up': 'സ്മാർട്ട് ഫോളോ-അപ്പ്',
      'notes': 'കൂടുതൽ വിവരങ്ങൾ',
      'weekly_checkin': 'ആഴ്ചയിലുള്ള പരിശോധന',
      'log_saved': 'വിവരങ്ങൾ സേവ് ചെയ്തു!',
      'penny_greeting': 'നമസ്കാരം {name}, ഞാൻ പെന്നി. ഇന്ന് എങ്ങനെയുണ്ട്?',
      'penny_status_on': 'നിങ്ങൾ ഇപ്പോൾ ആർത്തവ സമയത്താണ്.',
      'penny_status_delayed':
          'നിങ്ങളുടെ സൈക്കിൾ {days} ദിവസം വൈകിയിരിക്കുന്നു.',
      'penny_status_soon': 'നിങ്ങളുടെ ആർത്തവം ഉടൻ പ്രതീക്ഷിക്കുന്നു.',
      'penny_status_regular': 'നിങ്ങളുടെ സൈക്കിൾ ക്രമമായി കാണപ്പെടുന്നു.',
      'resp_delayed':
          'മാനസിക സമ്മർദ്ദം, ഭക്ഷണരീതിയിലെ മാറ്റങ്ങൾ അല്ലെങ്കിൽ ഉറക്കക്കുറവ് എന്നിവ കാരണം ആർത്തവം വൈകാം. കുറച്ചു ദിവസം കൂടി ഇത് നിരീക്ഷിക്കുന്നത് നന്നായിരിക്കും. 7 ദിവസത്തിൽ കൂടുതൽ വൈകുകയാണെങ്കിൽ ഡോക്ടറെ കാണുക.',
      'resp_anxious':
          'ആകാംക്ഷ തോന്നുന്നത് സ്വാഭാവികമാണ്. ലഘുവായ വ്യായാമമോ ദീർഘശ്വാസം എടുക്കുന്നതോ ശാന്തത നൽകാൻ സഹായിക്കും. ഞാൻ കേൾക്കാൻ ഇവിടെയുണ്ട്.',
      'resp_food':
          'നിങ്ങളുടെ ശരീരത്തിന് ഇപ്പോൾ കൂടുതൽ അയൺ അല്ലെങ്കിൽ ജലാംശം ആവശ്യമായി വന്നേക്കാം. ഇലക്കറികൾ അല്ലെങ്കിൽ അയൺ അടങ്ങിയ ഭക്ഷണങ്ങൾ ഊർജ്ജനില നിലനിർത്താൻ സഹായിക്കും.',
      'resp_sleep':
          'വിശ്രമം വളരെ പ്രധാനമാണ്. നല്ല ഉറക്കം നിങ്ങളുടെ ആർത്തവകാലത്തെ മാനസികാവസ്ഥയെ സ്വാധീനിക്കും. ഇന്ന് കൂടുതൽ വിശ്രമിക്കാൻ ശ്രമിക്കുക.',
      'resp_stress':
          'അമിതമായ മാനസിക സമ്മർദ്ദം സൈക്കിൾ ദൈർഘ്യത്തെ ബാധിച്ചേക്കാം. വിശ്രമിക്കാൻ ചെറിയ വഴികൾ കണ്ടെത്തുന്നത് ബാലൻസ് നിലനിർത്താൻ സഹായിക്കും.',
      'resp_lifestyle':
          'ദിനചര്യയിലെ മാറ്റങ്ങൾ ശരീരത്തെ ബാധിച്ചേക്കാം. ധാരാളം വെള്ളം കുടിക്കുന്നതും ചിട്ടയായ സമയം പാലിക്കുന്നതും ഗുണകരമാകും.',
      'resp_pain':
          'ആർത്തവവേദന അസ്വസ്ഥതയുണ്ടാക്കാം. ചൂടുവെള്ളം നിറച്ച ബാഗോ ലഘുവായ സ്ട്രെച്ചിംഗോ ചിലർക്ക് ആശ്വാസം നൽകും. ഇത് ഒരു രോഗനിർണ്ണയമല്ല.',
      'resp_symptoms':
          'ഹോർമോൺ വ്യതിയാനങ്ങൾ കാരണം വയർ വീർക്കുന്നതോ ഓക്കാനമോ ഉണ്ടായേക്കാം. ഇടവിട്ടുള്ള ലഘുഭക്ഷണവും വെള്ളം കുടിക്കുന്നതും ആശ്വാസം നൽകും.',
      'resp_doctor':
          'ശക്തമായ വേദനയോ അസാധാരണമായ മാറ്റങ്ങളോ ശ്രദ്ധയിൽപ്പെട്ടാൽ ഒരു ഗൈനക്കോളജിസ്റ്റിനെ കാണുന്നത് ഉചിതമായിരിക്കും.',
      'resp_default':
          'എനിക്ക് മനസ്സിലാകുന്നു. ദിവസവും ലക്ഷണങ്ങൾ രേഖപ്പെടുത്തുന്നത് പാറ്റേണുകൾ കണ്ടെത്താൻ സഹായിക്കും. വേറെ എന്തെങ്കിലും സംസാരിക്കാനുണ്ടോ?',
      'care_summary': 'കെയർ സമ്മറി',
      'consultation_tips': 'ഡോക്ടറെ കാണുമ്പോൾ',
      'when_to_seek_help': 'എപ്പോൾ സഹായം തേടണം',
      'share_summary': 'സമ്മറി പങ്കുവെക്കാം',
      'summary_copied': 'സമ്മറി കോപ്പി ചെയ്തു',
    },
    'kn': {
      'app_name': 'ನಾರಿ ಸೈಕಲ್ (Naari Cycle)',
      'tagline': 'ಪ್ರತಿ ಸೈಕಲ್ ಮುಖ್ಯ',
      'get_started': 'ಪ್ರಾರಂಭಿಸಿ',
      'next': 'ಮುಂದೆ',
      'save': 'ಉಳಿಸಿ',
      'loading': 'ಲೋಡ್ ಆಗುತ್ತಿದೆ...',
      'language_select': 'ಭಾಷೆ ಆಯ್ಕೆಮಾಡಿ',
      'name_entry': 'ನಿಮ್ಮ ಹೆಸರೇನು?',
      'name_hint': 'ನಿಮ್ಮ ಹೆಸರು ನಮೂದಿಸಿ',
      'period_setup': 'ಪಿರಿಯಡ್ ಸೆಟಪ್',
      'last_period_date': 'ಹಿಂದಿನ ಪಿರಿಯಡ್ ದಿನಾಂಕ',
      'cycle_length': 'ಸೈಕಲ್ ಅವಧಿ',
      'days': 'ದಿನಗಳು',
      'home': 'ಹೋಮ್',
      'tracker': 'ಟ್ರ್ಯಾಕರ್',
      'insights': 'ಇನ್ಸೈಟ್ಸ್',
      'penny': 'ಪೆನ್ನಿ',
      'care': 'ಕೇರ್',
      'good_morning': 'ಶುಭೋದಯ',
      'good_afternoon': 'ಶುಭ ಮಧ್ಯಾಹ್ನ',
      'good_evening': 'ಶುಭ ಸಂಜೆ',
      'cycle_day': 'ಸೈಕಲ್ ದಿನ',
      'expected_date': 'ನಿರೀಕ್ಷಿತ ದಿನಾಂಕ',
      'on_period': 'ಪಿರಿಯಡ್‌ನಲ್ಲಿದ್ದಾರೆ',
      'expected_soon': 'ಶೀಘ್ರದಲ್ಲೇ ನಿರೀಕ್ಷಿತ',
      'cycle_delayed': 'ಸೈಕಲ್ ವಿಳಂಬವಾಗಿದೆ',
      'cycle_regular': 'ಸೈಕಲ್ ನಿಯಮಿತವಾಗಿದೆ',
      'overdue': 'ದಿನಗಳ ವಿಳಂಬ',
      'what_we_noticed': 'ನಾವು ಗಮನಿಸಿದ್ದು',
      'disclaimer':
          'ಹಕ್ಕುತ್ಯಾಗ: ಈ ಆಪ್ ಮಾಹಿತಿ ಉದ್ದೇಶಗಳಿಗಾಗಿ ಮಾತ್ರ ಮತ್ತು ವೃತ್ತಿಪರ ವೈದ್ಯಕೀಯ ಸಲಹೆಗೆ ಬದಲಿಯಾಗಿಲ್ಲ.',
      'daily_log': 'ದೈನಂದಿನ ಲಾಗ್',
      'calendar': 'ಪಿರಿಯಡ್ ಕ್ಯಾಲೆಂಡರ್',
      'period_started': 'ಪಿರಿಯಡ್ ಪ್ರಾರಂಭವಾಯಿತೇ?',
      'yes': 'ಹೌದು',
      'no': 'ಇಲ್ಲ',
      'flow': 'ಹರಿವಿನ ತೀವ್ರತೆ',
      'light': 'ಕಡಿಮೆ',
      'medium': 'ಮಧ್ಯಮ',
      'heavy': 'ಹೆಚ್ಚು',
      'pain_level': 'ನೋವಿನ ಮಟ್ಟ',
      'mood': 'ಮೂಡ್',
      'energy': 'ಶಕ್ತಿ',
      'symptoms': 'ಲಕ್ಷಣಗಳು',
      'follow_up': 'ಸ್ಮಾರ್ಟ್ ಫಾಲೋ-ಅಪ್',
      'notes': 'ಹೆಚ್ಚಿನ ವಿವರಗಳನ್ನು ಸೇರಿಸಿ',
      'weekly_checkin': 'ವಾರದ ಚೆಕ್-ಇನ್',
      'log_saved': 'ಲಾಗ್ ಯಶಸ್ವಿಯಾಗಿ ಉಳಿಸಲಾಗಿದೆ!',
      'penny_greeting': 'ನಮಸ್ತೆ {name}, ನಾನು ಪೆನ್ನಿ. ಇಂದು ನಿಮಗೆ ಹೇಗನಿಸುತ್ತಿದೆ?',
      'penny_status_on': 'ನೀವು ಪ್ರಸ್ತುತ ನಿಮ್ಮ ಪಿರಿಯಡ್‌ನಲ್ಲಿದ್ದೀರಿ.',
      'penny_status_delayed': 'ನಿಮ್ಮ ಸೈಕಲ್ {days} ದಿನಗಳಷ್ಟು ವಿಳಂಬವಾಗಿದೆ.',
      'penny_status_soon': 'ನಿಮ್ಮ ಪಿರಿಯಡ್ ಶೀಘ್ರದಲ್ಲೇ ನಿರೀಕ್ಷಿಸಲಾಗಿದೆ.',
      'penny_status_regular': 'ನಿಮ್ಮ ಸೈಕಲ್ ನಿಯಮಿತವಾಗಿ ಕಂಡುಬರುತ್ತಿದೆ.',
      'resp_delayed':
          'ವಿಳಂಬವಾದ ಪಿರಿಯಡ್ ಒತ್ತಡ, ಆಹಾರದಲ್ಲಿನ ಬದಲಾವಣೆಗಳು ಅಥವಾ ನಿದ್ರೆಯ ಕೊರತೆಯಿಂದಾಗಿರಬಹುದು. ಈ ಬದಲಾವಣೆಗಳನ್ನು ಇನ್ನೂ ಕೆಲವು ದಿನಗಳವರೆಗೆ ಟ್ರ್ಯಾಕ್ ಮಾಡುವುದು ಉಪಯುಕ್ತವಾಗಬಹುದು. 7 ದಿನಗಳಿಗಿಂತ ಹೆಚ್ಚಾದರೆ ವೈದ್ಯರನ್ನು ಸಂಪರ್ಕಿಸಿ.',
      'resp_anxious':
          'ಆತಂಕಕ್ಕೊಳಗಾಗುವುದು ಸಹಜ. ಹಗುರವಾದ ಚಲನೆ ಅಥವಾ ಆಳವಾದ ಉಸಿರಾಟವು ಶಾಂತವಾಗಲು ಸಹಾಯ ಮಾಡಬಹುದು. ನಾನು ಕೇಳಲು ಇಲ್ಲಿದ್ದೇನೆ.',
      'resp_food':
          'ನಿಮ್ಮ ದೇಹಕ್ಕೆ ಈಗ ಹೆಚ್ಚುವರಿ ಕಬ್ಬಿಣಾಂಶ ಅಥವಾ ಹೈಡ್ರೇಶನ್ ಬೇಕಾಗಬಹುದು. ಎಲೆಕೋಸು ಅಥವಾ ಕಬ್ಬಿಣಾಂಶ ಭರಿತ ಆಹಾರಗಳು ನಿಮ್ಮ ಶಕ್ತಿಯ ಮಟ್ಟವನ್ನು ಕಾಪಾಡಿಕೊಳ್ಳಲು ಸಹಾಯ ಮಾಡಬಹುದು.',
      'resp_sleep':
          'ವಿಶ್ರಾಂತಿ ಬಹಳ ಮುಖ್ಯ. ಗುಣಮಟ್ಟದ ನಿದ್ರೆಯು ಕೆಲವೊಮ್ಮೆ ನಿಮ್ಮ ಸೈಕಲ್ ಸಮಯದಲ್ಲಿ ನೀವು ಹೇಗೆ ಭಾವಿಸುತ್ತೀರಿ ಎಂಬುದರ ಮೇಲೆ ಪರಿಣಾಮ ಬೀರಬಹುದು. ಇಂದು ಹೆಚ್ಚು ವಿಶ್ರಾಂತಿ ಪಡೆಯಲು ಪ್ರಯತ್ನಿಸಿ.',
      'resp_stress':
          'ಹೆಚ್ಚಿನ ಒತ್ತಡವು ಕೆಲವೊಮ್ಮೆ ನಿಮ್ಮ ಸೈಕಲ್ ಅವಧಿಯ ಮೇಲೆ ಪರಿಣಾಮ ಬೀರಬಹುದು. ವಿಶ್ರಾಂತಿ ಪಡೆಯಲು ಸಣ್ಣ ಮಾರ್ಗಗಳನ್ನು ಕಂಡುಹಿಡಿಯುವುದು ನಿಮ್ಮ ಸಮತೋಲನವನ್ನು ಕಾಪಾಡಿಕೊಳ್ಳಲು ಸಹಾಯ ಮಾಡಬಹುದು.',
      'resp_lifestyle':
          'ದಿನಚರಿಯ ಬದಲಾವಣೆಗಳು ಕೆಲವೊಮ್ಮೆ ನಿಮ್ಮ ದೇಹದ ಮೇಲೆ ಪರಿಣಾಮ ಬೀರಬಹುದು. ಹೈಡ್ರೇಟೆಡ್ ಆಗಿರುವುದು ಮತ್ತು ನಿಯಮಿತ ವೇಳಾಪಟ್ಟಿಯನ್ನು ಕಾಪಾಡಿಕೊಳ್ಳುವುದು ಉಪಯುಕ್ತವಾಗಬಹುದು.',
      'resp_pain':
          'ಪಿರಿಯಡ್ ನೋವು ಅಸ್ವಸ್ಥತೆಯನ್ನು ಉಂಟುಮಾಡಬಹುದು. ಬಿಸಿ ನೀರಿನ ಚೀಲ ಅಥವಾ ಹಗುರವಾದ ಸ್ಟ್ರೆಚ್‌ಗಳು ಕೆಲವು ಹುಡುಗಿಯರಿಗೆ ಸಹಾಯ ಮಾಡುತ್ತವೆ. ಇದು ರೋಗನಿರ್ಣಯವಲ್ಲ.',
      'resp_symptoms':
          'ಹಾರ್ಮೋನ್ ಬದಲಾವಣೆಗಳಿಂದಾಗಿ ಹೊಟ್ಟೆ ಉಬ್ಬುವುದು ಅಥವಾ ವಾಕರಿಕೆ ಉಂಟಾಗಬಹುದು. ಸಣ್ಣ, ಆಗಾಗ್ಗೆ ಊಟ ಮತ್ತು ಹೈಡ್ರೇಶನ್ ನಿಮಗೆ ಬೆಂಬಲ ನೀಡಬಹುದು.',
      'resp_doctor':
          'ನೀವು ತೀವ್ರವಾದ ನೋವು ಅಥವಾ ಅಸಾಮಾನ್ಯ ಮಾದರಿಗಳನ್ನು ಗಮನಿಸಿದರೆ, ವೃತ್ತಿಪರ ಮಾರ್ಗದರ್ಶನಕ್ಕಾಗಿ ಸ್ತ್ರೀರೋಗ ತಜ್ಞರನ್ನು ಸಂಪರ್ಕಿಸಲು ಪರಿಗಣಿಸಬಹುದು.',
      'resp_default':
          'ನನಗೆ ಅರ್ಥವಾಗುತ್ತಿದೆ. ಪ್ರತಿದಿನ ನಿಮ್ಮ ಲಕ್ಷಣಗಳನ್ನು ಟ್ರ್ಯಾಕ್ ಮಾಡುವುದು ನಮಗೆ ಮಾದರಿಗಳನ್ನು ಕಂಡುಹಿಡಿಯಲು ಸಹಾಯ ಮಾಡುತ್ತದೆ. ನೀವು ಇನ್ಯಾವುದರ ಬಗ್ಗೆ ಮಾತನಾಡಲು ಬಯಸುತ್ತೀರಾ?',
      'care_summary': 'ನಿಮ್ಮ ಕೇರ್ ಸಾರಾಂಶ',
      'consultation_tips': 'ಸಮಾಲೋಚನೆ ಬೆಂಬಲ',
      'when_to_seek_help': 'ಯಾವಾಗ ಸಹಾಯ ಪಡೆಯಬೇಕು',
      'share_summary': 'ಸಾರಾಂಶವನ್ನು ಹಂಚಿಕೊಳ್ಳಿ',
      'summary_copied': 'ಸಾರಾಂಶವನ್ನು ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ಗೆ ಕಾಪಿ ಮಾಡಲಾಗಿದೆ',
    },
  };

  String translate(String key, {Map<String, String>? arguments}) {
    String value =
        _localizedValues[locale.languageCode]?[key] ??
        _localizedValues['en']?[key] ??
        key;
    if (arguments != null) {
      arguments.forEach((k, v) {
        value = value.replaceAll('{$k}', v);
      });
    }
    return value;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['en', 'hi', 'ml', 'kn'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) =>
      Future.value(AppLocalizations(locale));

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
