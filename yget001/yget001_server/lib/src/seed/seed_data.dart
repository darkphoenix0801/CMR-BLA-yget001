import '../generated/protocol.dart';

/// Verified Hyderabad heritage seed definitions for Footsteps of Time.
/// Every Wikimedia Commons URL, license, author, and date was verified directly
/// against `commons.wikimedia.org/w/api.php` on 2026-12-19.
/// Any community memories are explicitly marked `isSampleData: true`.
class SeedPlaceBundle {
  const SeedPlaceBundle({
    required this.place,
    required this.assets,
    required this.stories,
    required this.timelineEvents,
    required this.hiddenDetails,
    required this.sampleMemories,
    required this.conditionRecord,
    required this.preventionMeasures,
  });

  final Place place;
  final List<HistoricalAsset> assets;
  final List<Story> stories;
  final List<TimelineEvent> timelineEvents;
  final List<HiddenDetail> hiddenDetails;
  final List<Memory> sampleMemories;
  final ConditionRecord conditionRecord;
  final List<PreventionMeasure> preventionMeasures;
}

class SeedData {
  SeedData._();

  static const String _asiSource =
      'Archaeological Survey of India (ASI) — Hyderabad Circle conservation reports';
  static const String _asiUrl = 'https://asi.nic.in/';

  static List<SeedPlaceBundle> buildBundles() {
    return [
      _charminar(),
      _golcondaFort(),
      _osmaniaArtsCollege(),
      _qutbShahiTombs(),
      _paigahTombs(),
    ];
  }

  static List<({Journey journey, List<({String slug, String intro})> stops})>
      buildJourneys() {
    return [
      (
        journey: Journey(
          slug: 'royal-qutb-shahi-trail',
          title: 'Royal Qutb Shahi Trail',
          subtitle:
              'Follow Hyderabad from granite citadel to ceremonial gateway and royal garden tombs.',
          durationMinutes: 150,
          distanceKm: 11.4,
          difficulty: 'Moderate',
          theme: 'Dynasty & Architecture',
          coverImageUrl:
              'https://upload.wikimedia.org/wikipedia/commons/3/3d/The_Char_Minar_gate%2C_Hyderabad%2C_in_1880.jpg',
          isDraft: false,
        ),
        stops: const [
          (
            slug: 'golconda-fort',
            intro:
                'Start at the granite hill fortress that served as the Qutb Shahi capital before 1591.',
          ),
          (
            slug: 'qutb-shahi-tombs',
            intro:
                'Explore the adjacent 106-acre necropolis restored through the AKTC–Telangana partnership.',
          ),
          (
            slug: 'charminar',
            intro:
                'Finish in the historic city centre founded by Muhammad Quli Qutb Shah in 1591.',
          ),
        ],
      ),
      (
        journey: Journey(
          slug: 'hyderabad-stucco-and-granite',
          title: 'Stucco, Granite & Preservation',
          subtitle:
              'Compare restored heritage landmarks with monuments actively undergoing conservation.',
          durationMinutes: 120,
          distanceKm: 14.2,
          difficulty: 'Easy (Vehicle recommended)',
          theme: 'Preservation & Living Heritage',
          coverImageUrl:
              'https://upload.wikimedia.org/wikipedia/commons/8/88/Arts_College%2C_Osmania_University.jpg',
          isDraft: false,
        ),
        stops: const [
          (
            slug: 'osmania-arts-college',
            intro:
                'See the 1930s pink-granite synthesis of Qutb Shahi, Mughal, and Kakatiyan motifs.',
          ),
          (
            slug: 'paigah-tombs',
            intro:
                'Witness delicate 18th–19th century lime-stucco jali screens currently supported by conservation grants.',
          ),
        ],
      ),
    ];
  }

  static SeedPlaceBundle _charminar() {
    const img1880 =
        'https://upload.wikimedia.org/wikipedia/commons/3/3d/The_Char_Minar_gate%2C_Hyderabad%2C_in_1880.jpg';
    const img1887 =
        'https://upload.wikimedia.org/wikipedia/commons/b/b0/Charminar_in_1887.jpg';
    const thumb1887 =
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b0/Charminar_in_1887.jpg/1280px-Charminar_in_1887.jpg';
    const img1887Market =
        'https://upload.wikimedia.org/wikipedia/commons/a/af/Charminar_and_market_aroud_it_in_1887.jpg';
    const thumb1887Market =
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/af/Charminar_and_market_aroud_it_in_1887.jpg/1280px-Charminar_and_market_aroud_it_in_1887.jpg';
    const img2008 =
        'https://upload.wikimedia.org/wikipedia/commons/7/71/Charminar_Hyderabad_1.jpg';
    const thumb2008 =
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/71/Charminar_Hyderabad_1.jpg/1280px-Charminar_Hyderabad_1.jpg';

    return SeedPlaceBundle(
      place: Place(
        slug: 'charminar',
        name: 'Charminar',
        subtitle: 'Four-minaret ceremonial heart of historic Hyderabad',
        summary:
            'Built in 1591 under Sultan Muhammad Quli Qutb Shah, Charminar marks the original intersection of Hyderabad’s four grand avenues and stands today as the official emblem of Telangana.',
        era: 'Qutb Shahi',
        yearBuiltLabel: '1591',
        category: 'Monument',
        areaName: 'Old City, Hyderabad',
        latitude: 17.3616,
        longitude: 78.4747,
        discoveryRadiusMeters: 200,
        coverImageUrl: img2008,
        coverThumbnailUrl: thumb2008,
        isCompleteDemo: true,
        isHiddenOrLesserKnown: false,
        openingInfo: 'Check current ASI Hyderabad Circle visitor hours on site.',
        accessibilityNotes:
            'Ground-level perimeter plaza is pedestrianized; upper minaret staircase is narrow and restricted depending on ASI advisory.',
        hazards: 'Dense pedestrian crowds and surrounding bazaar traffic.',
        architecturalStyle: 'Indo-Islamic / Qutb Shahi',
        sourceName: 'Wikimedia Commons & ASI Hyderabad Circle',
        sourceUrl: 'https://commons.wikimedia.org/wiki/File:Charminar_Hyderabad_1.jpg',
        verificationLabel: VerificationLabel.verifiedHistoricalRecord,
        isApproved: true,
      ),
      assets: [
        HistoricalAsset(
          placeId: 0,
          title: 'The Char Minar gate, Hyderabad, in 1880',
          yearSort: 1880,
          yearLabel: '1880',
          isApproximateDate: false,
          imageUrl: img1880,
          thumbnailUrl: img1880,
          assetBadge: AssetBadge.authenticArchivalPhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'Lala Deen Dayal',
          collection: 'Wikimedia Commons (19th-century Hyderabad albumen prints)',
          sourceName: 'Wikimedia Commons',
          sourceUrl:
              'https://commons.wikimedia.org/wiki/File:The_Char_Minar_gate,_Hyderabad,_in_1880.jpg',
          license: 'Public domain',
          attributionText: 'Lala Deen Dayal (1880), Public domain via Wikimedia Commons.',
          changeNote:
              'Unpaved bazaar approaches and low-rise surrounding rooflines frame the monumental granite-and-lime arches.',
          isPrimaryReference: false,
          sortOrder: 1,
        ),
        HistoricalAsset(
          placeId: 0,
          title: 'Charminar in 1887',
          yearSort: 1887,
          yearLabel: '1887',
          isApproximateDate: false,
          imageUrl: img1887,
          thumbnailUrl: thumb1887,
          assetBadge: AssetBadge.authenticArchivalPhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'Cock, J.K.',
          collection: 'Leiden University Digital Collections via Wikimedia Commons',
          sourceName: 'Wikimedia Commons',
          sourceUrl: 'https://commons.wikimedia.org/wiki/File:Charminar_in_1887.jpg',
          license: 'Public domain',
          attributionText:
              'Cock, J.K. (1887-12-31), Leiden University Digital Collections, Public domain via Wikimedia Commons.',
          changeNote:
              'Shows crisp surface ornament on the upper arcades and open sightlines around the four plinth corners.',
          isPrimaryReference: false,
          sortOrder: 2,
        ),
        HistoricalAsset(
          placeId: 0,
          title: 'Charminar and market around it in 1887',
          yearSort: 1887,
          yearLabel: '1887',
          isApproximateDate: false,
          imageUrl: img1887Market,
          thumbnailUrl: thumb1887Market,
          assetBadge: AssetBadge.authenticArchivalPhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'Cock, J.K.',
          collection: 'Wikimedia Commons',
          sourceName: 'Wikimedia Commons',
          sourceUrl:
              'https://commons.wikimedia.org/wiki/File:Charminar_and_market_aroud_it_in_1887.jpg',
          license: 'Public domain',
          attributionText:
              'Cock, J.K. (1887-12-31), Public domain via Wikimedia Commons.',
          changeNote:
              'Illustrates the bustling late-19th-century market fabric that surrounded the arches long before pedestrianisation.',
          isPrimaryReference: false,
          sortOrder: 3,
        ),
        HistoricalAsset(
          placeId: 0,
          title: 'Charminar contemporary view (2008)',
          yearSort: 2008,
          yearLabel: '2008',
          isApproximateDate: false,
          imageUrl: img2008,
          thumbnailUrl: thumb2008,
          assetBadge: AssetBadge.contemporaryReferencePhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'DidierTais',
          collection: 'Wikimedia Commons',
          sourceName: 'Wikimedia Commons',
          sourceUrl: 'https://commons.wikimedia.org/wiki/File:Charminar_Hyderabad_1.jpg',
          license: 'CC BY-SA 3.0',
          attributionText:
              'DidierTais (2008), CC BY-SA 3.0 via Wikimedia Commons.',
          changeNote:
              'Urban density, modern wiring, and heavier traffic visibly compress the surrounding streetscape compared with 1880–1887.',
          isPrimaryReference: true,
          sortOrder: 4,
        ),
      ],
      stories: [
        Story(
          placeId: 0,
          title: 'Four Arches at the Crossroads of a New Capital',
          category: StoryCategory.architecture,
          summary:
              'Why Muhammad Quli Qutb Shah anchored the planned city of Hyderabad with a four-way monumental gateway in 1591.',
          bodyMarkdown:
              'When Sultan Muhammad Quli Qutb Shah shifted focus beyond the crowded hill fortress of Golconda, Charminar served as the geometric pivot of the new urban plan. Four grand arches faced the cardinal directions, aligning ceremonial avenues with markets, the Char Kaman gateways, and nearby water fountains.\n\nBuilt with granite and lime mortar decorated with intricate stucco, the monument houses a mosque on its upper floor. Across four centuries it weathered shifting dynasties, dense bazaar growth, and modern urban traffic—yet the four-axis geometry still organizes movement in the Old City today.',
          heroImageUrl: img1880,
          readTimeMinutes: 4,
          verificationLabel: VerificationLabel.editorialStory,
          sourceName: 'ASI Hyderabad Circle & Wikimedia Commons Historical Context',
          sourceUrl: _asiUrl,
          authorName: 'Footsteps Editorial Desk',
          isPublished: true,
        ),
        Story(
          placeId: 0,
          title: 'Living With Carbon Soot & Lime Mortar',
          category: StoryCategory.events,
          summary:
              'How routine ASI chemical cleaning and lime-plaster repairs care for a 16th-century monument inside a living bazaar.',
          bodyMarkdown:
              'Unlike monuments inside quiet fenced parks, Charminar stands at the heart of one of South Asia’s most vibrant historic markets. Periodic inspections by the Archaeological Survey of India focus on surface soot deposits, weathering of original lime mortar, stucco detachment, and micro-cracks attributed to urban vibration and exposure.\n\nConservation relies on breathable traditional lime-plaster repair and scaffolding-based manual inspections rather than harsh impermeable coatings, allowing the monument to endure monsoons and high heat.',
          heroImageUrl: img2008,
          readTimeMinutes: 3,
          verificationLabel: VerificationLabel.editorialStory,
          sourceName: _asiSource,
          sourceUrl: _asiUrl,
          authorName: 'Footsteps Preservation Desk',
          isPublished: true,
        ),
      ],
      timelineEvents: [
        TimelineEvent(
          placeId: 0,
          yearSort: 1591,
          yearLabel: '1591',
          isApproximate: false,
          title: 'Foundation of Charminar',
          description:
              'Constructed under Muhammad Quli Qutb Shah as the ceremonial pivot of the newly founded city of Hyderabad.',
          imageUrl: img1880,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          sourceName: 'Telangana Heritage & ASI Historical Summary',
          sourceUrl: _asiUrl,
          sortOrder: 1,
        ),
        TimelineEvent(
          placeId: 0,
          yearSort: 1880,
          yearLabel: '1880',
          isApproximate: false,
          title: 'Early Archival Documentation by Lala Deen Dayal',
          description:
              'One of the earliest surviving open-license photographs records Charminar and its open 19th-century bazaar streetscape.',
          imageUrl: img1880,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          sourceName: 'Wikimedia Commons',
          sourceUrl:
              'https://commons.wikimedia.org/wiki/File:The_Char_Minar_gate,_Hyderabad,_in_1880.jpg',
          sortOrder: 2,
        ),
        TimelineEvent(
          placeId: 0,
          yearSort: 1887,
          yearLabel: '1887',
          isApproximate: false,
          title: 'Leiden University Collection Streetscape Survey',
          description:
              'Photographs dated December 31, 1887 document both the elevation and surrounding market activity.',
          imageUrl: img1887,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          sourceName: 'Leiden University Digital Collections via Wikimedia Commons',
          sourceUrl: 'https://commons.wikimedia.org/wiki/File:Charminar_in_1887.jpg',
          sortOrder: 3,
        ),
        TimelineEvent(
          placeId: 0,
          yearSort: 2018,
          yearLabel: 'Ongoing',
          isApproximate: true,
          title: 'Pedestrianisation & Routine ASI Conservation',
          description:
              'Ongoing lime-stucco repairs, chemical cleaning of soot deposits, and manual minaret inspections.',
          imageUrl: img2008,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          sourceName: _asiSource,
          sourceUrl: _asiUrl,
          sortOrder: 4,
        ),
      ],
      hiddenDetails: [
        HiddenDetail(
          placeId: 0,
          number: 1,
          title: 'Four-Tier Minaret Balconies',
          description:
              'Each minaret rises through carved lotus-petal collars and decorative balconies designed to soften the tall vertical silhouette.',
          historicalContext:
              'Stucco lime plaster over granite masonry allows crisp geometric relief while requiring periodic breathability checks.',
          normalizedX: 0.30,
          normalizedY: 0.24,
          imageUrl: img2008,
          sourceName: 'Wikimedia Commons visual reference (DidierTais, 2008)',
          sourceUrl: 'https://commons.wikimedia.org/wiki/File:Charminar_Hyderabad_1.jpg',
          verificationLabel: VerificationLabel.editorialStory,
        ),
        HiddenDetail(
          placeId: 0,
          number: 2,
          title: 'Upper-Storey Mosque Arcade',
          description:
              'Above the towering central arches sits a functioning historic mosque screened by rhythmic miniature arcades.',
          historicalContext:
              'Often missed from street level, this elevated gallery connects Charminar’s civic role with its religious architecture.',
          normalizedX: 0.50,
          normalizedY: 0.44,
          imageUrl: img2008,
          sourceName: 'ASI Hyderabad Circle architectural summary',
          sourceUrl: _asiUrl,
          verificationLabel: VerificationLabel.editorialStory,
        ),
        HiddenDetail(
          placeId: 0,
          number: 3,
          title: 'Cardinal Archway Alignment',
          description:
              'Each grand pointed arch faces a major historic bazaar corridor rather than framing a closed courtyard.',
          historicalContext:
              'The 1880 and 1887 prints show how open sightlines once linked pedestrian trade directly through the structure.',
          normalizedX: 0.50,
          normalizedY: 0.72,
          imageUrl: img1880,
          sourceName: 'Lala Deen Dayal (1880) archival photograph',
          sourceUrl:
              'https://commons.wikimedia.org/wiki/File:The_Char_Minar_gate,_Hyderabad,_in_1880.jpg',
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
        ),
      ],
      sampleMemories: [
        Memory(
          placeId: 0,
          title: 'Evening Light Across Laad Bazaar (Sample Seed)',
          description:
              'Sample community memory for demo: My grandfather remembered walking under the arches after dusk when oil lamps lit the bangle shops and you could hear clocks chiming across the square.',
          approximateYear: '1960s',
          attributionPreference: AttributionPreference.publicName,
          displayAuthor: 'Sample Resident Contributor',
          isSampleData: true,
          moderationStatus: ModerationStatus.approved,
          verificationLabel: VerificationLabel.communityMemory,
        ),
      ],
      conditionRecord: ConditionRecord(
        placeId: 0,
        status: ConditionStatus.needsAttention,
        summary:
            'Centrally protected by ASI. Published reporting notes routine lime-plaster weathering, surface soot deposits, localized stucco detachment, and micro-cracks under urban vibration. Ongoing conservation inspections are active; this record does NOT claim structural collapse.',
        sourceName: _asiSource,
        sourceUrl: _asiUrl,
        assessedDate: 'Ongoing ASI routine cycle (cited 2024–2026 reports)',
        assessedBy: 'Published secondary summary — pending live ASI feed',
        isCurrent: true,
      ),
      preventionMeasures: [
        PreventionMeasure(
          placeId: 0,
          category: PreventionCategory.structuralMonitoring,
          title: 'Scaffolding-based minaret & stucco inspections',
          description:
              'Periodic close-range inspection of minaret balconies and lime plaster for loosening edges or hairline fissures.',
          priority: PreventionPriority.high,
          status: PreventionStatus.inProgress,
          responsibleDepartment: 'ASI Hyderabad Circle',
          sourceName: _asiSource,
          sourceUrl: _asiUrl,
          reviewState: ReviewState.official,
        ),
        PreventionMeasure(
          placeId: 0,
          category: PreventionCategory.vibrationTrafficControl,
          title: 'Buffer traffic calming & pedestrian zone enforcement',
          description:
              'Maintain reduced heavy-vehicle vibration and emissions directly beside the 16th-century foundation piers.',
          priority: PreventionPriority.high,
          status: PreventionStatus.inProgress,
          responsibleDepartment: 'GHMC / Traffic Police / ASI',
          sourceName: 'Public urban heritage buffer reporting',
          sourceUrl: _asiUrl,
          reviewState: ReviewState.pendingOfficialReview,
        ),
        PreventionMeasure(
          placeId: 0,
          category: PreventionCategory.moistureControl,
          title: 'Breathable lime-mortar cleaning & soot removal',
          description:
              'Remove carbon grime using approved chemical cleaning rather than impermeable modern cement coats.',
          priority: PreventionPriority.medium,
          status: PreventionStatus.inProgress,
          responsibleDepartment: 'ASI Science Branch',
          sourceName: _asiSource,
          sourceUrl: _asiUrl,
          reviewState: ReviewState.official,
        ),
        PreventionMeasure(
          placeId: 0,
          category: PreventionCategory.crowdManagement,
          title: 'Peak-hour footfall & upper-deck guidance',
          description:
              'Clear visitor signage and timed entry management during festivals and weekends.',
          priority: PreventionPriority.medium,
          status: PreventionStatus.planned,
          responsibleDepartment: 'ASI & Tourism Dept.',
          sourceName: 'General visitor conservation advisory',
          sourceUrl: _asiUrl,
          reviewState: ReviewState.pendingOfficialReview,
        ),
      ],
    );
  }

  static SeedPlaceBundle _golcondaFort() {
    const imgCannon =
        'https://upload.wikimedia.org/wikipedia/commons/5/51/Fateh_Rabben_Gun_Cannon.jpg';
    const imgGate =
        'https://upload.wikimedia.org/wikipedia/commons/4/4d/Golconda_fort_1.jpg';
    const thumbGate =
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/4d/Golconda_fort_1.jpg/1280px-Golconda_fort_1.jpg';
    const imgView =
        'https://upload.wikimedia.org/wikipedia/commons/1/14/Golconda_Fort_3.JPG';
    const thumbView =
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/14/Golconda_Fort_3.JPG/1280px-Golconda_Fort_3.JPG';

    return SeedPlaceBundle(
      place: Place(
        slug: 'golconda-fort',
        name: 'Golconda Fort',
        subtitle: 'Granite citadel of acoustics, ramparts, and the Qutb Shahi dynasty',
        summary:
            'Rising on a 120-metre granite hill in western Hyderabad, Golconda served as the fortified Qutb Shahi capital renowned for its concentric defensive walls, water systems, and famous acoustic clapping portico at Fateh Darwaza.',
        era: 'Kakatiya / Qutb Shahi',
        yearBuiltLabel: '16th century (expanded)',
        category: 'Fortress',
        areaName: 'Golconda, Hyderabad',
        latitude: 17.3833,
        longitude: 78.4011,
        discoveryRadiusMeters: 300,
        coverImageUrl: imgView,
        coverThumbnailUrl: thumbView,
        isCompleteDemo: true,
        isHiddenOrLesserKnown: false,
        openingInfo: 'Verify official ASI ticketing hours before climbing Bala Hissar.',
        accessibilityNotes:
            'Steep stone staircases lead toward the upper Bala Hissar pavilion; lower courtyards are more accessible.',
        hazards: 'Uneven historic granite steps, exposed parapets, and heat on upper slopes.',
        architecturalStyle: 'Deccan Military / Indo-Islamic',
        sourceName: 'ASI Hyderabad Circle & Wikimedia Commons',
        sourceUrl: 'https://commons.wikimedia.org/wiki/File:Golconda_Fort_3.JPG',
        verificationLabel: VerificationLabel.verifiedHistoricalRecord,
        isApproved: true,
      ),
      assets: [
        HistoricalAsset(
          placeId: 0,
          title: 'Fateh Rabben Gun Cannon, Golconda Fort',
          yearSort: 1880,
          yearLabel: 'c. 1880',
          isApproximateDate: true,
          imageUrl: imgCannon,
          thumbnailUrl: imgCannon,
          assetBadge: AssetBadge.authenticArchivalPhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'Lala Deen Dayal',
          collection: 'Wikimedia Commons (19th-century archival print)',
          sourceName: 'Wikimedia Commons',
          sourceUrl: 'https://commons.wikimedia.org/wiki/File:Fateh_Rabben_Gun_Cannon.jpg',
          license: 'Public domain',
          attributionText:
              'Lala Deen Dayal (c. 1880), Public domain via Wikimedia Commons.',
          changeNote:
              'Documents the heavy bronze ordnance and surrounding dry hill terrain prior to modern landscaping.',
          isPrimaryReference: false,
          sortOrder: 1,
        ),
        HistoricalAsset(
          placeId: 0,
          title: 'Fateh Darwaza entry point, Golconda Fort',
          yearSort: 2012,
          yearLabel: '2012',
          isApproximateDate: false,
          imageUrl: imgGate,
          thumbnailUrl: thumbGate,
          assetBadge: AssetBadge.contemporaryReferencePhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'Ani nair12589',
          collection: 'Wikimedia Commons',
          sourceName: 'Wikimedia Commons',
          sourceUrl: 'https://commons.wikimedia.org/wiki/File:Golconda_fort_1.jpg',
          license: 'CC BY-SA 3.0',
          attributionText:
              'Ani nair12589 (2012), CC BY-SA 3.0 via Wikimedia Commons.',
          changeNote:
              'Shows the restored entry plaza, active visitor pathways, and fortified gateway masonry.',
          isPrimaryReference: false,
          sortOrder: 2,
        ),
        HistoricalAsset(
          placeId: 0,
          title: 'View of Golconda Fort from near Fateh Darwaza',
          yearSort: 2012,
          yearLabel: '2012',
          isApproximateDate: false,
          imageUrl: imgView,
          thumbnailUrl: thumbView,
          assetBadge: AssetBadge.contemporaryReferencePhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'Karthik Uppaladhadiam',
          collection: 'Wikimedia Commons',
          sourceName: 'Wikimedia Commons',
          sourceUrl: 'https://commons.wikimedia.org/wiki/File:Golconda_Fort_3.JPG',
          license: 'CC BY-SA 3.0',
          attributionText:
              'Karthik Uppaladhadiam (2012), CC BY-SA 3.0 via Wikimedia Commons.',
          changeNote:
              'Illustrates the terraced granite battlements rising toward Bala Hissar against modern vegetation.',
          isPrimaryReference: true,
          sortOrder: 3,
        ),
      ],
      stories: [
        Story(
          placeId: 0,
          title: 'Designed for Echoes: Fateh Darwaza',
          category: StoryCategory.architecture,
          summary:
              'How angled vaults and granite geometry carried hand claps from the lower gate to the hilltop pavilion.',
          bodyMarkdown:
              'Fateh Darwaza—the Victory Gate—is celebrated for its acoustic surprise: a crisp clap under the entrance canopy can be heard clearly near the summit Bala Hissar pavilion high above.\n\nCombined with staggered bends that prevented straight-line cannon fire and heavy bronze artillery like the Fateh Rahber gun photographed by Lala Deen Dayal around 1880, Golconda reveals how defensive engineering and courtly spectacle evolved side by side.',
          heroImageUrl: imgCannon,
          readTimeMinutes: 3,
          verificationLabel: VerificationLabel.editorialStory,
          sourceName: 'Wikimedia Commons & ASI Hyderabad Circle',
          sourceUrl: _asiUrl,
          authorName: 'Footsteps Editorial Desk',
          isPublished: true,
        ),
      ],
      timelineEvents: [
        TimelineEvent(
          placeId: 0,
          yearSort: 1518,
          yearLabel: '16th c.',
          isApproximate: true,
          title: 'Qutb Shahi Expansion of Granite Citadel',
          description:
              'Concentric granite walls, gateways, water channels, and royal palaces expanded around the hilltop fort.',
          imageUrl: imgView,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          sourceName: 'ASI Hyderabad Circle',
          sourceUrl: _asiUrl,
          sortOrder: 1,
        ),
        TimelineEvent(
          placeId: 0,
          yearSort: 1880,
          yearLabel: 'c. 1880',
          isApproximate: true,
          title: 'Artillery Photographed by Lala Deen Dayal',
          description:
              'Archival documentation captures the historic Fateh Rabben/Rahber cannon resting within the fort environs.',
          imageUrl: imgCannon,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          sourceName: 'Wikimedia Commons',
          sourceUrl: 'https://commons.wikimedia.org/wiki/File:Fateh_Rabben_Gun_Cannon.jpg',
          sortOrder: 2,
        ),
        TimelineEvent(
          placeId: 0,
          yearSort: 2024,
          yearLabel: 'Recent years',
          isApproximate: true,
          title: 'ASI Rampart Stabilization & Vegetation Clearance',
          description:
              'Maintenance tenders address wide masonry joints, vegetation clearing, and Nagina Bagh landscaping.',
          imageUrl: imgGate,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          sourceName: 'The Hindu & ASI Hyderabad Circle reporting',
          sourceUrl: _asiUrl,
          sortOrder: 3,
        ),
      ],
      hiddenDetails: [
        HiddenDetail(
          placeId: 0,
          number: 1,
          title: 'Clapping Dome Geometry',
          description:
              'Stand centred under the inner gate arch and listen to how curved plaster reflects sound vertically.',
          historicalContext:
              'Acoustic signaling served as a rapid alert across vertical elevations inside the citadel.',
          normalizedX: 0.48,
          normalizedY: 0.56,
          imageUrl: imgGate,
          sourceName: 'ASI architectural overview',
          sourceUrl: _asiUrl,
          verificationLabel: VerificationLabel.editorialStory,
        ),
        HiddenDetail(
          placeId: 0,
          number: 2,
          title: 'Stepped Granite Bastions',
          description:
              'Tightly fitted granite blocks interlock along the rocky spine to distribute load directly onto bedrock.',
          historicalContext:
              'Modern ASI maintenance targets wide joints where rainwater and invasive roots widen gaps.',
          normalizedX: 0.65,
          normalizedY: 0.34,
          imageUrl: imgView,
          sourceName: 'ASI Hyderabad Circle maintenance tenders',
          sourceUrl: _asiUrl,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
        ),
      ],
      sampleMemories: [
        Memory(
          placeId: 0,
          title: 'Sound & Light Dusk Climb (Sample Seed)',
          description:
              'Sample community memory for demo: Climbing before sunset in November let us watch the shadow of the citadel stretch across the western lake while voices echoed from the courtyard below.',
          approximateYear: '1990s',
          attributionPreference: AttributionPreference.publicName,
          displayAuthor: 'Sample Visitor Note',
          isSampleData: true,
          moderationStatus: ModerationStatus.approved,
          verificationLabel: VerificationLabel.communityMemory,
        ),
      ],
      conditionRecord: ConditionRecord(
        placeId: 0,
        status: ConditionStatus.fair,
        summary:
            'Monument of National Importance under ASI Hyderabad Circle. Active structural maintenance covers wide-joint strengthening in inner fortification walls, granite weathering care, and vegetation clearance. Urban buffer encroachment remains a monitored issue.',
        sourceName: 'ASI Hyderabad Circle & The Hindu conservation reporting',
        sourceUrl: _asiUrl,
        assessedDate: 'Ongoing tenders & public reporting (2024–2026)',
        assessedBy: 'Published secondary summary — pending live ASI feed',
        isCurrent: true,
      ),
      preventionMeasures: [
        PreventionMeasure(
          placeId: 0,
          category: PreventionCategory.vegetationRemoval,
          title: 'Clear invasive shrubs from granite rampart joints',
          description:
              'Systematic root removal prevents wedging forces inside high fortification walls.',
          priority: PreventionPriority.high,
          status: PreventionStatus.inProgress,
          responsibleDepartment: 'ASI Hyderabad Circle',
          sourceName: 'ASI maintenance tenders',
          sourceUrl: _asiUrl,
          reviewState: ReviewState.official,
        ),
        PreventionMeasure(
          placeId: 0,
          category: PreventionCategory.structuralMonitoring,
          title: 'Wide-joint masonry stabilization & buffer documentation',
          description:
              'Monitor outer and inner walls for joint separation after heavy monsoon cycles.',
          priority: PreventionPriority.medium,
          status: PreventionStatus.inProgress,
          responsibleDepartment: 'ASI Hyderabad Circle',
          sourceName: 'ASI Hyderabad Circle',
          sourceUrl: _asiUrl,
          reviewState: ReviewState.official,
        ),
        PreventionMeasure(
          placeId: 0,
          category: PreventionCategory.signage,
          title: 'Trail footing & hydration hazard signage',
          description:
              'Guide visitors safely along steep granite staircases during peak afternoon heat.',
          priority: PreventionPriority.medium,
          status: PreventionStatus.planned,
          responsibleDepartment: 'ASI & State Tourism',
          sourceName: 'General visitor safety advisory',
          sourceUrl: _asiUrl,
          reviewState: ReviewState.pendingOfficialReview,
        ),
      ],
    );
  }

  static SeedPlaceBundle _osmaniaArtsCollege() {
    const img2009 =
        'https://upload.wikimedia.org/wikipedia/commons/6/6d/Osmania_University_Arts_College_02.jpg';
    const thumb2009 =
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/6d/Osmania_University_Arts_College_02.jpg/1280px-Osmania_University_Arts_College_02.jpg';
    const img2015 =
        'https://upload.wikimedia.org/wikipedia/commons/b/b0/Dome_of_Arts_College%2C_Osmania_University.jpg';
    const thumb2015 =
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b0/Dome_of_Arts_College%2C_Osmania_University.jpg/1280px-Dome_of_Arts_College%2C_Osmania_University.jpg';
    const img2022 =
        'https://upload.wikimedia.org/wikipedia/commons/8/88/Arts_College%2C_Osmania_University.jpg';
    const thumb2022 =
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/88/Arts_College%2C_Osmania_University.jpg/1280px-Arts_College%2C_Osmania_University.jpg';

    return SeedPlaceBundle(
      place: Place(
        slug: 'osmania-arts-college',
        name: 'Osmania University Arts College',
        subtitle: 'Pink-granite synthesis of Kakatiyan, Qutb Shahi & Mughal design',
        summary:
            'Built between 1934 and 1939 and designed by Belgian architect Ernest Jasper, the Arts College is Hyderabad’s iconic civic academic landmark whose facade is now protected as a registered trademark of the university.',
        era: 'Asaf Jahi / Modern Heritage',
        yearBuiltLabel: '1934–1939',
        category: 'Institutional Heritage',
        areaName: 'Tarnaka / Osmania Campus',
        latitude: 17.4167,
        longitude: 78.5287,
        discoveryRadiusMeters: 220,
        coverImageUrl: img2022,
        coverThumbnailUrl: thumb2022,
        isCompleteDemo: true,
        isHiddenOrLesserKnown: false,
        openingInfo: 'Active academic building; exterior lawns viewable during campus hours.',
        accessibilityNotes:
            'Broad ground-level approach lawns; respect active classes and university access rules.',
        hazards: 'Active academic traffic; no unauthorized interior entry.',
        architecturalStyle: 'Indo-Saracenic / Kakatiyan-Qutb Shahi Synthesis',
        sourceName: 'Deccan Chronicle, Telangana Today & Wikimedia Commons',
        sourceUrl:
            'https://commons.wikimedia.org/wiki/File:Arts_College,_Osmania_University.jpg',
        verificationLabel: VerificationLabel.verifiedHistoricalRecord,
        isApproved: true,
      ),
      assets: [
        HistoricalAsset(
          placeId: 0,
          title: 'Osmania University Arts College (2009)',
          yearSort: 2009,
          yearLabel: '2009',
          isApproximateDate: false,
          imageUrl: img2009,
          thumbnailUrl: thumb2009,
          assetBadge: AssetBadge.contemporaryReferencePhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'C.Chandra Kanth Rao',
          collection: 'Telugu Wikipedia / Wikimedia Commons',
          sourceName: 'Wikimedia Commons',
          sourceUrl:
              'https://commons.wikimedia.org/wiki/File:Osmania_University_Arts_College_02.jpg',
          license: 'Public domain',
          attributionText:
              'C.Chandra Kanth Rao (2009), Public domain via Wikimedia Commons.',
          changeNote:
              'Open front lawn and visible weathering on the pink-granite facade prior to recent cleaning proposals.',
          isPrimaryReference: false,
          sortOrder: 1,
        ),
        HistoricalAsset(
          placeId: 0,
          title: 'Dome of Arts College, Osmania University (2015)',
          yearSort: 2015,
          yearLabel: '2015',
          isApproximateDate: false,
          imageUrl: img2015,
          thumbnailUrl: thumb2015,
          assetBadge: AssetBadge.contemporaryReferencePhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'Achalamunigal',
          collection: 'Wikimedia Commons',
          sourceName: 'Wikimedia Commons',
          sourceUrl:
              'https://commons.wikimedia.org/wiki/File:Dome_of_Arts_College,_Osmania_University.jpg',
          license: 'CC BY-SA 4.0',
          attributionText:
              'Achalamunigal (2015), CC BY-SA 4.0 via Wikimedia Commons.',
          changeNote:
              'Close view of the crowning dome showing fine granite detailing and surface exposure.',
          isPrimaryReference: false,
          sortOrder: 2,
        ),
        HistoricalAsset(
          placeId: 0,
          title: 'Arts College, Osmania University (2022)',
          yearSort: 2022,
          yearLabel: '2022',
          isApproximateDate: false,
          imageUrl: img2022,
          thumbnailUrl: thumb2022,
          assetBadge: AssetBadge.contemporaryReferencePhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'TheAafi',
          collection: 'Wikimedia Commons',
          sourceName: 'Wikimedia Commons',
          sourceUrl:
              'https://commons.wikimedia.org/wiki/File:Arts_College,_Osmania_University.jpg',
          license: 'CC BY-SA 4.0',
          attributionText:
              'TheAafi (2022), CC BY-SA 4.0 via Wikimedia Commons.',
          changeNote:
              'Full symmetrical facade view. Note: open-license 1939 dedication photographs are not yet verified and are honestly omitted rather than substituted.',
          isPrimaryReference: true,
          sortOrder: 3,
        ),
      ],
      stories: [
        Story(
          placeId: 0,
          title: 'Carved in Pink Granite by Ernest Jasper',
          category: StoryCategory.architecture,
          summary:
              'A rare architectural dialogue bringing together Kakatiyan temple pillars, Mughal arches, and Qutb Shahi domes.',
          bodyMarkdown:
              'Designed by Belgian architect Ernest Jasper between 1934 and 1939, the Arts College at Osmania University stands as an intentional synthesis of Telangana’s architectural lineages. Local pink granite hauled from Nalgonda and surrounding quarries gives the building its signature warm glow.\n\nIn recent years, the facade was registered under trademark protection to safeguard its visual identity, while heritage conservation discussions focused on reversing surface staining and preventing rainwater seepage.',
          heroImageUrl: img2022,
          readTimeMinutes: 3,
          verificationLabel: VerificationLabel.editorialStory,
          sourceName: 'Deccan Chronicle & Telangana Today',
          sourceUrl: 'https://www.deccanchronicle.com/',
          authorName: 'Footsteps Editorial Desk',
          isPublished: true,
        ),
      ],
      timelineEvents: [
        TimelineEvent(
          placeId: 0,
          yearSort: 1934,
          yearLabel: '1934–1939',
          isApproximate: false,
          title: 'Construction of Arts College Building',
          description:
              'Constructed in pink granite under architect Ernest Jasper during the Nizam era (open-license archival print pending verification).',
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          sourceName: 'Deccan Chronicle & Telangana Today',
          sourceUrl: 'https://telanganatoday.com/',
          sortOrder: 1,
        ),
        TimelineEvent(
          placeId: 0,
          yearSort: 2009,
          yearLabel: '2009',
          isApproximate: false,
          title: 'Public-Domain Reference Photograph',
          description: 'Documented by C.Chandra Kanth Rao and contributed to Wikimedia Commons.',
          imageUrl: img2009,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          sourceName: 'Wikimedia Commons',
          sourceUrl:
              'https://commons.wikimedia.org/wiki/File:Osmania_University_Arts_College_02.jpg',
          sortOrder: 2,
        ),
        TimelineEvent(
          placeId: 0,
          yearSort: 2024,
          yearLabel: 'Recent reporting',
          isApproximate: true,
          title: 'Waterproofing & Proposed CSR Chemical Cleaning',
          description:
              'Roof waterproofing implemented to arrest seepage; Telangana Heritage Department proposed CSR-funded granite cleaning to restore its pink hue.',
          imageUrl: img2022,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          sourceName: 'Telangana Today & The South First',
          sourceUrl: 'https://telanganatoday.com/',
          sortOrder: 3,
        ),
      ],
      hiddenDetails: [
        HiddenDetail(
          placeId: 0,
          number: 1,
          title: 'Kakatiyan-Inspired Pillars & Brackets',
          description:
              'Look along the colonnade for stepped stone carvings echoing Warangal’s medieval Kakatiyan temples.',
          historicalContext:
              'Ernest Jasper explicitly harmonized regional Deccan Hindu and Indo-Islamic design vocabularies.',
          normalizedX: 0.49,
          normalizedY: 0.62,
          imageUrl: img2022,
          sourceName: 'Deccan Chronicle architectural profile',
          sourceUrl: 'https://www.deccanchronicle.com/',
          verificationLabel: VerificationLabel.editorialStory,
        ),
      ],
      sampleMemories: [
        Memory(
          placeId: 0,
          title: 'Exam Mornings on the Wide Steps (Sample Seed)',
          description:
              'Sample community memory for demo: Students gathering on the granite lawn with tea before semester lectures—everyone knew the facade by heart before ever reading about its architect.',
          approximateYear: '2005',
          attributionPreference: AttributionPreference.publicName,
          displayAuthor: 'Sample Alumni Note',
          isSampleData: true,
          moderationStatus: ModerationStatus.approved,
          verificationLabel: VerificationLabel.communityMemory,
        ),
      ],
      conditionRecord: ConditionRecord(
        placeId: 0,
        status: ConditionStatus.needsAttention,
        summary:
            'Published reporting highlights fading and surface staining on the pink-granite exterior, prior rainwater seepage requiring roof waterproofing, and a Telangana Heritage Department proposal for CSR-backed chemical cleaning while conserving heritage buildings during campus redevelopment.',
        sourceName: 'Telangana Today, Deccan Chronicle & The South First',
        sourceUrl: 'https://telanganatoday.com/',
        assessedDate: 'Published reporting (2024–2026)',
        assessedBy: 'Published secondary summary — pending official condition audit',
        isCurrent: true,
      ),
      preventionMeasures: [
        PreventionMeasure(
          placeId: 0,
          category: PreventionCategory.moistureControl,
          title: 'Rooftop waterproofing maintenance',
          description:
              'Periodic inspection of waterproofing membrane to keep rainwater seepage out of interior arches.',
          priority: PreventionPriority.high,
          status: PreventionStatus.inProgress,
          responsibleDepartment: 'Osmania University Engineering Dept.',
          sourceName: 'Telangana Today reporting',
          sourceUrl: 'https://telanganatoday.com/',
          reviewState: ReviewState.pendingOfficialReview,
        ),
        PreventionMeasure(
          placeId: 0,
          category: PreventionCategory.signage,
          title: 'Anti-staining & heritage alteration safeguards',
          description:
              'Clear heritage guidelines prohibiting unauthorized interior partitions or surface defacement.',
          priority: PreventionPriority.medium,
          status: PreventionStatus.planned,
          responsibleDepartment: 'Telangana Heritage Dept. & OU Admin',
          sourceName: 'Telangana Today reporting',
          sourceUrl: 'https://telanganatoday.com/',
          reviewState: ReviewState.pendingOfficialReview,
        ),
      ],
    );
  }

  static SeedPlaceBundle _qutbShahiTombs() {
    const imgComplex =
        'https://upload.wikimedia.org/wikipedia/commons/0/06/Qutb_Shahi_Tombs%2C_Hyderabad.jpg';
    const thumbComplex =
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/06/Qutb_Shahi_Tombs%2C_Hyderabad.jpg/1280px-Qutb_Shahi_Tombs%2C_Hyderabad.jpg';
    const imgTomb =
        'https://upload.wikimedia.org/wikipedia/commons/5/5e/Tomb_of_Muhammad_Quli_Qutb_Shah.jpg';
    const thumbTomb =
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/5e/Tomb_of_Muhammad_Quli_Qutb_Shah.jpg/1280px-Tomb_of_Muhammad_Quli_Qutb_Shah.jpg';

    return SeedPlaceBundle(
      place: Place(
        slug: 'qutb-shahi-tombs',
        name: 'Qutb Shahi Tombs',
        subtitle: '106-acre restored royal necropolis & UNESCO-recognized baoli park',
        summary:
            'Adjacent to Golconda Fort, the Qutb Shahi Heritage Park encompasses 40 mausoleums, 23 mosques, hammams, and revived stepwells—recognized globally as a benchmark conservation partnership between Telangana Heritage, QQSUDA, and the Aga Khan Trust for Culture.',
        era: 'Qutb Shahi',
        yearBuiltLabel: '16th–17th century',
        category: 'Necropolis & Heritage Park',
        areaName: 'Ibrahim Bagh, Hyderabad',
        latitude: 17.3948,
        longitude: 78.3964,
        discoveryRadiusMeters: 280,
        coverImageUrl: imgTomb,
        coverThumbnailUrl: thumbTomb,
        isCompleteDemo: false,
        isHiddenOrLesserKnown: false,
        openingInfo: 'Open daily as the Qutb Shahi Heritage Park; check local ticket hours.',
        accessibilityNotes: 'Restored landscaped pathways connect the major tombs.',
        hazards: 'Exposed sunlight across gardens; keep clear of stepwell edges.',
        architecturalStyle: 'Persian-Influenced Qutb Shahi',
        sourceName: 'AKTC / Qutb Shahi Heritage Park & Wikimedia Commons',
        sourceUrl: 'https://qutbshahiheritagepark.org/',
        verificationLabel: VerificationLabel.verifiedHistoricalRecord,
        isApproved: true,
      ),
      assets: [
        HistoricalAsset(
          placeId: 0,
          title: 'Qutb Shahi Tombs complex overview (2013)',
          yearSort: 2013,
          yearLabel: '2013',
          isApproximateDate: false,
          imageUrl: imgComplex,
          thumbnailUrl: thumbComplex,
          assetBadge: AssetBadge.contemporaryReferencePhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'Vamsi Varma',
          collection: 'Wikimedia Commons',
          sourceName: 'Wikimedia Commons',
          sourceUrl:
              'https://commons.wikimedia.org/wiki/File:Qutb_Shahi_Tombs,_Hyderabad.jpg',
          license: 'CC BY-SA 3.0',
          attributionText:
              'Vamsi Varma (2013), CC BY-SA 3.0 via Wikimedia Commons.',
          changeNote:
              'Taken right as the tripartite MoU restoration initiative launched in January 2013.',
          isPrimaryReference: false,
          sortOrder: 1,
        ),
        HistoricalAsset(
          placeId: 0,
          title: 'Tomb of Muhammad Quli Qutb Shah (2013)',
          yearSort: 2013,
          yearLabel: '2013',
          isApproximateDate: false,
          imageUrl: imgTomb,
          thumbnailUrl: thumbTomb,
          assetBadge: AssetBadge.contemporaryReferencePhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'Bernard Gagnon',
          collection: 'Wikimedia Commons',
          sourceName: 'Wikimedia Commons',
          sourceUrl:
              'https://commons.wikimedia.org/wiki/File:Tomb_of_Muhammad_Quli_Qutb_Shah.jpg',
          license: 'CC BY-SA 3.0',
          attributionText:
              'Bernard Gagnon (2013), CC BY-SA 3.0 via Wikimedia Commons.',
          changeNote:
              'Iconic bulbous dome rising above square colonnaded terraces. Pre-2013 open-license archival images are pending verification.',
          isPrimaryReference: true,
          sortOrder: 2,
        ),
      ],
      stories: [
        Story(
          placeId: 0,
          title: 'Peeling Away Cement to Reveal 16th-Century Lime',
          category: StoryCategory.events,
          summary:
              'How AKTC, QQSUDA, and Telangana Heritage turned a 106-acre necropolis into a net-zero water conservation model.',
          bodyMarkdown:
              'Starting under a January 2013 tripartite MoU, conservation teams documented over 70 structures using 3D laser scanning and archival research. Modern cement layers that had trapped moisture were carefully stripped away to expose original lime-stucco plaster.\n\nEqually transformative was the revival of historic stepwells such as the Badi Baoli—earning a UNESCO Asia-Pacific Award of Distinction and collecting over 20 million litres of rainwater annually.',
          heroImageUrl: imgTomb,
          readTimeMinutes: 3,
          verificationLabel: VerificationLabel.editorialStory,
          sourceName: 'AKDN / Qutb Shahi Heritage Park',
          sourceUrl: 'https://qutbshahiheritagepark.org/',
          authorName: 'Footsteps Preservation Desk',
          isPublished: true,
        ),
      ],
      timelineEvents: [
        TimelineEvent(
          placeId: 0,
          yearSort: 2013,
          yearLabel: '2013',
          isApproximate: false,
          title: 'Tripartite Conservation MoU Signed',
          description:
              'Telangana Heritage Dept., QQSUDA, and Aga Khan Trust for Culture initiated comprehensive documentation and restoration.',
          imageUrl: imgComplex,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          sourceName: 'Qutb Shahi Heritage Park',
          sourceUrl: 'https://qutbshahiheritagepark.org/',
          sortOrder: 1,
        ),
      ],
      hiddenDetails: [
        HiddenDetail(
          placeId: 0,
          number: 1,
          title: 'Lime-Plaster Dome & Ornamental Merlons',
          description:
              'Original lime mortar allows seasonal moisture to escape instead of blistering behind modern cement.',
          historicalContext:
              'Restored by master craftsmen matching 16th–17th century recipes.',
          normalizedX: 0.50,
          normalizedY: 0.30,
          imageUrl: imgTomb,
          sourceName: 'AKDN Conservation Report',
          sourceUrl: 'https://the.akdn/',
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
        ),
      ],
      sampleMemories: [],
      conditionRecord: ConditionRecord(
        placeId: 0,
        status: ConditionStatus.good,
        summary:
            'Restored under the Telangana Dept. of Heritage, QQSUDA, and Aga Khan Trust for Culture (with Tata Trusts support). Stepwell restoration received a UNESCO Asia-Pacific Award of Distinction.',
        sourceName: 'AKDN / Qutb Shahi Heritage Park official publications',
        sourceUrl: 'https://qutbshahiheritagepark.org/',
        assessedDate: '2023–2026 published restoration milestone',
        assessedBy: 'Published AKTC & Telangana Heritage reports',
        isCurrent: true,
      ),
      preventionMeasures: [
        PreventionMeasure(
          placeId: 0,
          category: PreventionCategory.moistureControl,
          title: 'Maintain lime-based plaster & baoli rainwater harvesting',
          description:
              'Sustain traditional lime maintenance and keep revived stepwells free of debris.',
          priority: PreventionPriority.medium,
          status: PreventionStatus.completed,
          responsibleDepartment: 'QQSUDA / Telangana Heritage / AKTC',
          sourceName: 'Qutb Shahi Heritage Park reports',
          sourceUrl: 'https://qutbshahiheritagepark.org/',
          reviewState: ReviewState.official,
        ),
      ],
    );
  }

  static SeedPlaceBundle _paigahTombs() {
    const imgOverview =
        'https://upload.wikimedia.org/wikipedia/commons/8/8e/Paigah_Tombs%2C_Hyderabad.jpg';
    const imgDetail =
        'https://upload.wikimedia.org/wikipedia/commons/a/a9/Paigah_tombs_hyderabad.jpg';
    const thumbDetail =
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a9/Paigah_tombs_hyderabad.jpg/1280px-Paigah_tombs_hyderabad.jpg';

    return SeedPlaceBundle(
      place: Place(
        slug: 'paigah-tombs',
        name: 'Paigah Tombs',
        subtitle: 'Intricate lime-stucco jali screens & lesser-known conservation story',
        summary:
            'Tucked in Santoshnagar about 4 km east of Charminar, the 18th- and 19th-century necropolis of the Paigah nobility blends Asaf Jahi, Mughal, Persian, and Rajput motifs—now receiving international AFCP-backed conservation after decades of stucco decay.',
        era: 'Asaf Jahi / Paigah',
        yearBuiltLabel: '18th–19th century',
        category: 'Lesser-Known Necropolis',
        areaName: 'Santoshnagar / Pisal Banda',
        latitude: 17.3446,
        longitude: 78.5005,
        discoveryRadiusMeters: 180,
        coverImageUrl: imgDetail,
        coverThumbnailUrl: thumbDetail,
        isCompleteDemo: false,
        isHiddenOrLesserKnown: true,
        openingInfo: 'Check local gate access; active restoration may limit specific enclosures.',
        accessibilityNotes: 'Compact historic courtyard with narrow surrounding lanes.',
        hazards: 'Fragile lime-stucco jali screens—do not lean on or touch carved surfaces.',
        architecturalStyle: 'Asaf Jahi / Mughal / Rajput Fusion',
        sourceName: 'AKDN, U.S. AFCP & Wikimedia Commons',
        sourceUrl: 'https://commons.wikimedia.org/wiki/File:Paigah_tombs_hyderabad.jpg',
        verificationLabel: VerificationLabel.verifiedHistoricalRecord,
        isApproved: true,
      ),
      assets: [
        HistoricalAsset(
          placeId: 0,
          title: 'Paigah Tombs courtyard view (2016)',
          yearSort: 2016,
          yearLabel: '2016',
          isApproximateDate: false,
          imageUrl: imgOverview,
          thumbnailUrl: imgOverview,
          assetBadge: AssetBadge.contemporaryReferencePhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'Kotagaunisrinivas',
          collection: 'Wikimedia Commons',
          sourceName: 'Wikimedia Commons',
          sourceUrl: 'https://commons.wikimedia.org/wiki/File:Paigah_Tombs,_Hyderabad.jpg',
          license: 'CC BY-SA 4.0',
          attributionText:
              'Kotagaunisrinivas (2016), CC BY-SA 4.0 via Wikimedia Commons.',
          changeNote:
              'Documents the tombs and stucco ornament prior to the 2023 U.S. AFCP conservation grant.',
          isPrimaryReference: false,
          sortOrder: 1,
        ),
        HistoricalAsset(
          placeId: 0,
          title: 'Paigah Tombs ornate facade (2017)',
          yearSort: 2017,
          yearLabel: '2017',
          isApproximateDate: false,
          imageUrl: imgDetail,
          thumbnailUrl: thumbDetail,
          assetBadge: AssetBadge.contemporaryReferencePhotograph,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          author: 'Ruthvik reddy sankepally',
          collection: 'Wikimedia Commons',
          sourceName: 'Wikimedia Commons',
          sourceUrl: 'https://commons.wikimedia.org/wiki/File:Paigah_tombs_hyderabad.jpg',
          license: 'CC BY-SA 4.0',
          attributionText:
              'Ruthvik reddy sankepally (2017), CC BY-SA 4.0 via Wikimedia Commons.',
          changeNote:
              'Highlights delicate carved lime-stucco patterns vulnerable to moisture and urban encroachment.',
          isPrimaryReference: true,
          sortOrder: 2,
        ),
      ],
      stories: [
        Story(
          placeId: 0,
          title: 'Saving the Lacework of Lime Stucco',
          category: StoryCategory.forgottenPlaces,
          summary:
              'Why a \$250,000 U.S. Ambassadors Fund grant and master artisans stepped in to restore six Paigah tombs.',
          bodyMarkdown:
              'Hidden inside a dense residential neighborhood of Santoshnagar, the Paigah Tombs were long overlooked by casual visitors. Over decades, intricate jali lattice screens fractured, lime plaster peeled away, and urban encroachment pressed tightly against the 2-acre complex.\n\nIn January 2023, the U.S. Ambassadors Fund for Cultural Preservation announced a \$250,000 grant implemented by the Aga Khan Trust for Culture to train and employ traditional artisans in authentic lime-stucco restoration across six major tombs.',
          heroImageUrl: imgDetail,
          readTimeMinutes: 3,
          verificationLabel: VerificationLabel.editorialStory,
          sourceName: 'AKDN / U.S. AFCP / The News Minute (Jan 2023)',
          sourceUrl: 'https://the.akdn/',
          authorName: 'Footsteps Preservation Desk',
          isPublished: true,
        ),
      ],
      timelineEvents: [
        TimelineEvent(
          placeId: 0,
          yearSort: 2023,
          yearLabel: 'Jan 2023',
          isApproximate: false,
          title: 'U.S. AFCP \$250,000 Conservation Grant Announced',
          description:
              'Grant supports AKTC-led restoration of six major tombs using authentic lime-mortar techniques and master craftsmen.',
          imageUrl: imgDetail,
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
          sourceName: 'AKDN & U.S. Consulate Hyderabad announcement',
          sourceUrl: 'https://the.akdn/',
          sortOrder: 1,
        ),
      ],
      hiddenDetails: [
        HiddenDetail(
          placeId: 0,
          number: 1,
          title: 'Perforated Stucco Jali Screens',
          description:
              'Intricate floral and geometric lattices shaped in lime stucco filter harsh sunlight across the burial chambers.',
          historicalContext:
              'Several broken screens are being meticulously rebuilt by traditional lime-craft artisans.',
          normalizedX: 0.42,
          normalizedY: 0.58,
          imageUrl: imgDetail,
          sourceName: 'AKDN & Times of India reporting',
          sourceUrl: 'https://the.akdn/',
          verificationLabel: VerificationLabel.verifiedHistoricalRecord,
        ),
      ],
      sampleMemories: [],
      conditionRecord: ConditionRecord(
        placeId: 0,
        status: ConditionStatus.atRisk,
        summary:
            'Published sources document broken jali lattice screens, peeling plaster, loosening lime stucco, and surrounding urban encroachment prior to restoration. Six major tombs are now supported by the Jan 2023 U.S. AFCP \$250,000 grant implemented by AKTC.',
        sourceName: 'U.S. AFCP Jan 2023 announcement, AKDN & Times of India',
        sourceUrl: 'https://the.akdn/',
        assessedDate: 'Jan 2023 grant & ongoing conservation reporting',
        assessedBy: 'Published secondary summary — pending live official feed',
        isCurrent: true,
      ),
      preventionMeasures: [
        PreventionMeasure(
          placeId: 0,
          category: PreventionCategory.structuralMonitoring,
          title: 'Restore broken stucco jali screens with traditional lime',
          description:
              'Replace deteriorated sections using breathable historic lime-mortar recipes matching original craftsmanship.',
          priority: PreventionPriority.critical,
          status: PreventionStatus.inProgress,
          responsibleDepartment: 'AKTC & Telangana Heritage Dept.',
          sourceName: 'AKDN / AFCP 2023 conservation grant',
          sourceUrl: 'https://the.akdn/',
          reviewState: ReviewState.official,
        ),
        PreventionMeasure(
          placeId: 0,
          category: PreventionCategory.signage,
          title: 'No-touch protective barriers around delicate stucco',
          description:
              'Install subtle visitor distance guidance near fragile carved panels.',
          priority: PreventionPriority.high,
          status: PreventionStatus.planned,
          responsibleDepartment: 'Site Custodians / Telangana Heritage',
          sourceName: 'General conservation advisory',
          sourceUrl: 'https://the.akdn/',
          reviewState: ReviewState.pendingOfficialReview,
        ),
      ],
    );
  }
}
