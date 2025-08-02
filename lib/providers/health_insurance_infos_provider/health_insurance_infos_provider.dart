import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/models/content/content.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_values/quebec_values_view.dart';

final healthInsuranceInformationsProvider = Provider<List<Content>>(
  (ref) {
    return [
      Content(
        title: 'Renew my health insurance card',
        description:
            "If your health insurance card expires, you'll need to pay upfront and submit a claim later. There's a \$25 fee if your card expires for more than 6 months.",
        imagePath: Images.insuranceCardPng,
        routePath: '',
      ),
      Content(
        title: 'Find out if a medication is covered',
        description:
            "Over 8,000 medications are covered by public insurance. The list is updated regularly, but there may be exceptions.",
        imagePath: Images.medicationCoveragePng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Replace or correct a health insurance card',
        description:
            "You can replace a lost or broken health insurance card online or by mail. There may be fees associated with replacements or corrections.",
        imagePath: Images.replaceInsuranceCardPng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Request reimbursement for covered services',
        description:
            "You can claim reimbursement for covered healthcare services. Reimbursement is subject to specific conditions.",
        imagePath: Images.requestReimbursementPng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Find a family doctor',
        description:
            "To find a family doctor or nurse practitioner, you can register on the GAMF waiting list. Waiting times vary by region.",
        imagePath: Images.findFamilyDoctorPng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Planning for My End of Life Medical Care',
        description:
            "You can choose your medical care in advance. Your wishes will be followed if you can't decide later.",
        imagePath: Images.planningForMyEndOfLifePng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Formalize my consent to organ and tissue donation',
        description:
            "You can consent to organ and tissue donation by registering with the RAMQ or using a sticker on your card. One donation can help many people.",
        imagePath: Images.formalizeDonationPng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title:
            'Birth or adoption: how to register your child for health insurance',
        description:
            "Update your child's health insurance after birth or adoption. Steps depend on where they were born and their immigration status.",
        imagePath: Images.birthOrAdoptionPng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title:
            "Your child's 18th birthday: should you extend your parental drug insurance?",
        description:
            "Your child can have public drug insurance if they live in Quebec for at least 6 months. When they turn 18, you might need to contact us to continue their coverage.",
        imagePath: Images.child18BirthdayPng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'End or cessation of studies: have you informed your insurer?',
        description:
            "If your child is 18-25 and studying full-time, they may be covered by your drug insurance. But coverage stops if they stop studying before 26.",
        imagePath: Images.cessationOfStudiesPng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Our job: does your employer offer drug insurance?',
        description:
            "Check your drug insurance when you change jobs or join a new organization. Some employers offer private insurance, which you must join if you don't already have one (unless you're 65 or older).",
        imagePath: Images.drugInsurancePng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'New couple: what are the effects on your drug insurance?',
        description:
            "If you get married, you may need to update your health insurance coverage. Notify the ministry if you get married and are covered by health insurance.",
        imagePath: Images.newCouplePng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'End of employment or temporary absence',
        description:
            "If you're unemployed or on leave from work, check your drug insurance coverage. All Quebec residents must have prescription drug insurance.",
        imagePath: Images.temporaryAbsencePng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Separation or divorce',
        description:
            "If you divorce or separate, you may need to update your health insurance coverage.",
        imagePath: Images.separationOrDivorcePng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Moving',
        description:
            "Inform us when you move within or outside Quebec. Keep your address and your children's addresses updated if you're covered by Quebec health insurance.",
        imagePath: Images.movingPng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Financial aid with claim book',
        description:
            "If you receive social assistance, you'll automatically be registered for drug insurance. But when you stop receiving benefits, you may need to update your coverage.",
        imagePath: Images.financialAidPng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Your 65th birthday',
        description:
            "At age 65, you automatically get public drug insurance. But if you also qualify for private insurance, you must choose one.",
        imagePath: Images.sixtyFifthBirthdayPng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Retirement',
        description:
            "At age 65, you automatically get public drug insurance. But if you also qualify for private insurance, you must choose one.",
        imagePath: Images.retirementPng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Death of a loved one',
        description:
            "If a loved one dies, you may need to take steps regarding their health and drug insurance.",
        imagePath: Images.deathOfLovedOnePng,
        routePath: QuebecValuesView.route,
      ),
    ];
  },
);
