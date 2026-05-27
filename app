import React, { useState, useMemo } from 'react';
import { MapPin, Clock, DollarSign, ExternalLink, Briefcase, GraduationCap, Building, Palette, HeartPulse } from 'lucide-react';

// Real Bay Area Summer Programs for High School Juniors/Rising Seniors
const INTERNSHIP_DATA = [
  {
    id: 1,
    title: "Project Pull Summer Internship",
    organization: "City of San Francisco",
    industry: "Civic & Government",
    commitment: "Full-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "An 8-week paid summer internship providing SF high school students with opportunities in architecture, business, engineering, and science across various City departments.",
    link: "https://www.sf.gov/topic-internships-with-the-city",
    tags: ["Government", "Engineering", "Business"]
  },
  {
    id: 2,
    title: "Exploratorium High School Explainer Internship",
    organization: "The Exploratorium",
    industry: "Education & STEM",
    commitment: "Part-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "Assist in engaging visitors, enhancing public speaking skills, and gaining hands-on experience in science communication at one of SF's premier science museums.",
    link: "https://explainers.exploratorium.edu/highschool/",
    tags: ["Museum", "Science", "Public Speaking"]
  },
  {
    id: 3,
    title: "Meta Summer Academy Internship",
    organization: "Meta",
    industry: "Technology",
    commitment: "Full-time",
    isPaid: true,
    location: "Menlo Park, CA",
    description: "Externs learn about the day-to-day operations of a major tech company. Throughout the six-week program, students build work experience and bolster tech skills.",
    link: "https://www.metacareers.com/",
    tags: ["Tech", "Coding", "Mentorship"]
  },
  {
    id: 4,
    title: "Stanford Institutes of Medicine Summer Research Program (SIMR)",
    organization: "Stanford University",
    industry: "Healthcare & Medicine",
    commitment: "Full-time",
    isPaid: false,
    location: "Stanford, CA",
    description: "An eight-week commuter research experience for high school juniors and seniors interested in biomedical science. Work in an active research lab under graduate researchers.",
    link: "https://simr.stanford.edu/",
    tags: ["Biomedical", "Research", "Lab Experience"]
  },
  {
    id: 5,
    title: "Careers in Science (CiS) Intern Program",
    organization: "California Academy of Sciences",
    industry: "Education & STEM",
    commitment: "Part-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "A multi-year, paid program running after school and on weekends (with summer hours) where you contribute to scientific research and public education initiatives.",
    link: "https://www.calacademy.org/careers-in-science-cis-intern-program",
    tags: ["Museum", "Research", "Multi-year"]
  },
  {
    id: 6,
    title: "Sandia National Laboratories Student Internship",
    organization: "Sandia National Laboratories",
    industry: "Technology",
    commitment: "Full-time",
    isPaid: true,
    location: "Livermore, CA",
    description: "Offers high school students hands-on experience in engineering and technical projects, fostering interest in STEM careers with competitive stipends.",
    link: "https://www.sandia.gov/careers/students-postdocs/internships/",
    tags: ["Engineering", "National Lab", "STEM"]
  },
  {
    id: 7,
    title: "Galaxy Explorers Internship Program",
    organization: "Chabot Space & Science Center",
    industry: "Education & STEM",
    commitment: "Part-time",
    isPaid: false,
    location: "Oakland, CA",
    description: "Engages students in science education and outreach, developing skills in communication and astronomy while working alongside museum educators.",
    link: "https://chabotspace.org/education/galaxy-explorers/",
    tags: ["Astronomy", "Volunteer", "Space"]
  },
  {
    id: 8,
    title: "Experiences in Research (EIR)",
    organization: "Berkeley Lab",
    industry: "Education & STEM",
    commitment: "Full-time",
    isPaid: false,
    location: "Berkeley, CA",
    description: "Summer internships for students to gain hands-on experience with professionals at Berkeley Lab. Work directly on cutting-edge STEM projects.",
    link: "https://k12education.lbl.gov/programs/high-school",
    tags: ["Research", "STEM", "National Lab"]
  },
  {
    id: 9,
    title: "SF YouthWorks",
    organization: "City of San Francisco (JCYC)",
    industry: "Civic & Government",
    commitment: "Part-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "Paid internship program for 11th-12th graders to work alongside city employees at various departments, such as the airport, library, and public utilities commission.",
    link: "https://www.jcycworkhub.org/programs/youthworks",
    tags: ["Public Service", "Career Prep", "Local Government"]
  },
  {
    id: 10,
    title: "UCSF High School Intern Program (HIP)",
    organization: "UC San Francisco",
    industry: "Healthcare & Medicine",
    commitment: "Full-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "An 8-week summer internship allowing students to gain experience in biomedical research. Work directly in UCSF laboratories.",
    link: "https://sep.ucsf.edu",
    tags: ["STEM", "Research", "SFUSD Students Priority"]
  },
  {
    id: 11,
    title: "Art Speak Internship",
    organization: "Asian Art Museum",
    industry: "Arts & Design",
    commitment: "Part-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "Discover Asia's art and cultural traditions, connect with peers, and gain exposure to the Bay Area art scene through workshops and meeting local artists.",
    link: "https://asianart.org/museum-blog/art-speak/",
    tags: ["Art History", "Cultural", "Museum"]
  },
  {
    id: 12,
    title: "Youth MOJO",
    organization: "Chinese Progressive Association",
    industry: "Civic & Government",
    commitment: "Part-time",
    isPaid: false,
    location: "San Francisco, CA",
    description: "Develops leadership, communication, advocacy, and organizing skills with a focus on social issues such as housing, education justice, and workers' rights.",
    link: "https://cpasf.org/youth-mojo/",
    tags: ["Social Justice", "Advocacy", "Leadership"]
  }
];

const INDUSTRIES = ["All", "Healthcare & Medicine", "Technology", "Arts & Design", "Civic & Government", "Education & STEM"];
const COMMITMENTS = ["All", "Full-time", "Part-time"];

export default function App() {
  const [selectedIndustry, setSelectedIndustry] = useState("All");
  const [selectedCommitment, setSelectedCommitment] = useState("All");
  const [requirePaid, setRequirePaid] = useState(false);
  const [selectedLocation, setSelectedLocation] = useState("All");

  const LOCATIONS = useMemo(() => {
    const locs = Array.from(new Set(INTERNSHIP_DATA.map(i => i.location)));
    return ["All", ...locs.sort()];
  }, []);

  // Filter Logic
  const filteredInternships = useMemo(() => {
    return INTERNSHIP_DATA.filter((internship) => {
      const industryMatch = selectedIndustry === "All" || internship.industry === selectedIndustry;
      const commitmentMatch = selectedCommitment === "All" || internship.commitment === selectedCommitment;
      const paidMatch = requirePaid ? internship.isPaid : true;
      const locationMatch = selectedLocation === "All" || internship.location === selectedLocation;
      
      return industryMatch && commitmentMatch && paidMatch && locationMatch;
    });
  }, [selectedIndustry, selectedCommitment, requirePaid, selectedLocation]);

  const getIndustryIcon = (industry) => {
    switch (industry) {
      case "Healthcare & Medicine": return <HeartPulse className="w-5 h-5" />;
      case "Technology": return <Building className="w-5 h-5" />;
      case "Arts & Design": return <Palette className="w-5 h-5" />;
      case "Civic & Government": return <Briefcase className="w-5 h-5" />;
      case "Education & STEM": return <GraduationCap className="w-5 h-5" />;
      default: return <Briefcase className="w-5 h-5" />;
    }
  };

  return (
    <div className="min-h-screen bg-gray-50 text-gray-800 font-sans selection:bg-blue-200">
      {/* Header */}
      <header className="bg-blue-900 text-white py-12 px-6 shadow-md">
        <div className="max-w-5xl mx-auto">
          <h1 className="text-4xl md:text-5xl font-bold mb-4 tracking-tight">Bay Area Summer Internship Matcher</h1>
          <p className="text-blue-100 text-lg md:text-xl max-w-2xl">
            A tool for rising high school seniors. Filter by your interests and availability to find legitimate summer programs, research opportunities, and paid internships in the San Francisco Bay Area.
          </p>
        </div>
      </header>

      <main className="max-w-5xl mx-auto px-6 py-8 flex flex-col md:flex-row gap-8">
        
        {/* Filters Sidebar */}
        <aside className="w-full md:w-1/3 flex-shrink-0 space-y-8 bg-white p-6 rounded-2xl shadow-sm border border-gray-100 h-fit sticky top-6">
          <div>
            <h2 className="text-lg font-semibold mb-4 border-b pb-2 flex items-center gap-2">
              <MapPin className="w-5 h-5 text-blue-600" /> My Preferences
            </h2>
            
            {/* Industry Filter */}
            <div className="mb-6">
              <label className="block text-sm font-medium text-gray-700 mb-2">Interest / Field</label>
              <select 
                className="w-full bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block p-3 cursor-pointer outline-none transition-colors"
                value={selectedIndustry}
                onChange={(e) => setSelectedIndustry(e.target.value)}
              >
                {INDUSTRIES.map(ind => (
                  <option key={ind} value={ind}>{ind}</option>
                ))}
              </select>
            </div>

            {/* Location Filter */}
            <div className="mb-6">
              <label className="block text-sm font-medium text-gray-700 mb-2">City / Location</label>
              <select 
                className="w-full bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block p-3 cursor-pointer outline-none transition-colors"
                value={selectedLocation}
                onChange={(e) => setSelectedLocation(e.target.value)}
              >
                {LOCATIONS.map(loc => (
                  <option key={loc} value={loc}>{loc}</option>
                ))}
              </select>
            </div>

            {/* Commitment Filter */}
            <div className="mb-6">
              <label className="block text-sm font-medium text-gray-700 mb-2">Time Commitment</label>
              <div className="flex flex-wrap gap-2">
                {COMMITMENTS.map(commit => (
                  <button
                    key={commit}
                    onClick={() => setSelectedCommitment(commit)}
                    className={`px-4 py-2 rounded-full text-sm font-medium transition-colors border ${
                      selectedCommitment === commit 
                        ? 'bg-blue-600 text-white border-blue-600' 
                        : 'bg-white text-gray-600 border-gray-300 hover:bg-gray-50'
                    }`}
                  >
                    {commit}
                  </button>
                ))}
              </div>
            </div>

            {/* Paid Filter */}
            <div className="mb-2">
              <label className="flex items-center gap-3 cursor-pointer bg-green-50 p-3 rounded-lg border border-green-100 hover:bg-green-100 transition-colors">
                <div className="relative flex items-center">
                  <input 
                    type="checkbox" 
                    className="w-5 h-5 text-green-600 bg-white border-gray-300 rounded focus:ring-green-500 focus:ring-2 cursor-pointer"
                    checked={requirePaid}
                    onChange={(e) => setRequirePaid(e.target.checked)}
                  />
                </div>
                <span className="text-sm font-medium text-green-800 flex items-center gap-1">
                  <DollarSign className="w-4 h-4" /> Must be a paid opportunity
                </span>
              </label>
            </div>
          </div>
          
          <div className="bg-blue-50 rounded-xl p-4 border border-blue-100 text-sm text-blue-800">
            <strong>Counselor's Note:</strong> Application deadlines typically range from January to March for Summer programs. Make sure to check the specific program sites early!
          </div>
        </aside>

        {/* Results Area */}
        <section className="w-full md:w-2/3">
          <div className="flex justify-between items-end mb-6">
            <h2 className="text-2xl font-bold text-gray-800">
              Matched Programs
            </h2>
            <span className="text-sm font-medium text-gray-500 bg-gray-200 px-3 py-1 rounded-full">
              {filteredInternships.length} Results
            </span>
          </div>

          <div className="space-y-5">
            {filteredInternships.length > 0 ? (
              filteredInternships.map((internship) => (
                <div key={internship.id} className="bg-white rounded-2xl p-6 shadow-sm border border-gray-200 hover:shadow-md transition-shadow group">
                  <div className="flex justify-between items-start mb-3">
                    <div>
                      <div className="flex items-center gap-2 mb-1 text-sm font-medium text-blue-600">
                        {getIndustryIcon(internship.industry)}
                        {internship.industry}
                      </div>
                      <h3 className="text-xl font-bold text-gray-900 group-hover:text-blue-700 transition-colors">
                        {internship.title}
                      </h3>
                      <p className="text-gray-600 font-medium">{internship.organization}</p>
                    </div>
                    {internship.isPaid && (
                      <span className="bg-green-100 text-green-800 text-xs font-bold px-3 py-1 rounded-full flex items-center gap-1">
                        <DollarSign className="w-3 h-3" /> PAID
                      </span>
                    )}
                  </div>
                  
                  <p className="text-gray-600 text-sm mt-3 mb-4 leading-relaxed">
                    {internship.description}
                  </p>
                  
                  <div className="flex flex-wrap items-center gap-4 text-sm text-gray-500 mb-5">
                    <div className="flex items-center gap-1.5 bg-gray-50 px-2.5 py-1 rounded-md border border-gray-100">
                      <MapPin className="w-4 h-4" /> {internship.location}
                    </div>
                    <div className="flex items-center gap-1.5 bg-gray-50 px-2.5 py-1 rounded-md border border-gray-100">
                      <Clock className="w-4 h-4" /> {internship.commitment}
                    </div>
                  </div>

                  <div className="flex flex-wrap items-center justify-between gap-4 pt-4 border-t border-gray-100">
                    <div className="flex flex-wrap gap-2">
                      {internship.tags.map(tag => (
                        <span key={tag} className="text-xs font-medium text-gray-500 bg-gray-100 px-2 py-1 rounded">
                          #{tag}
                        </span>
                      ))}
                    </div>
                    <a 
                      href={internship.link} 
                      target="_blank" 
                      rel="noreferrer"
                      className="inline-flex items-center gap-2 text-sm font-semibold text-white bg-blue-600 hover:bg-blue-700 px-4 py-2 rounded-lg transition-colors"
                    >
                      View Program <ExternalLink className="w-4 h-4" />
                    </a>
                  </div>
                </div>
              ))
            ) : (
              <div className="bg-white rounded-2xl p-12 text-center border border-dashed border-gray-300">
                <div className="w-16 h-16 bg-gray-100 text-gray-400 rounded-full flex items-center justify-center mx-auto mb-4">
                  <Briefcase className="w-8 h-8" />
                </div>
                <h3 className="text-lg font-bold text-gray-900 mb-2">No exact matches found</h3>
                <p className="text-gray-500 max-w-sm mx-auto">
                  Try adjusting your filters. Some amazing opportunities might be hidden because they are part-time or unpaid.
                </p>
                <button 
                  onClick={() => {
                    setSelectedIndustry("All");
                    setSelectedCommitment("All");
                    setRequirePaid(false);
                    setSelectedLocation("All");
                  }}
                  className="mt-6 text-blue-600 font-semibold hover:underline"
                >
                  Clear all filters
                </button>
              </div>
            )}
          </div>
        </section>
      </main>
    </div>
  );
}
import React, { useState, useMemo } from 'react';
import { MapPin, Clock, DollarSign, ExternalLink, Briefcase, GraduationCap, Building, Palette, HeartPulse } from 'lucide-react';

// Real Bay Area Summer Programs for High School Juniors/Rising Seniors
const INTERNSHIP_DATA = [
  // --- CIVIC, GOVERNMENT, & ENVIRONMENTAL ---
  {
    id: 1,
    title: "Project Pull Summer Internship",
    organization: "City of San Francisco",
    industry: "Civic & Government",
    commitment: "Full-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "An 8-week paid summer internship providing SF high school students with opportunities in architecture, business, engineering, and science across various City departments.",
    link: "https://www.sf.gov/topic-internships-with-the-city",
    tags: ["Government", "Engineering", "Business"]
  },
  {
    id: 2,
    title: "SF YouthWorks",
    organization: "City of San Francisco (JCYC)",
    industry: "Civic & Government",
    commitment: "Part-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "Paid internship program for 11th-12th graders to work alongside city employees at various departments, such as the airport, library, and public utilities commission.",
    link: "https://www.jcycworkhub.org/programs/youthworks",
    tags: ["Public Service", "Career Prep", "Local Government"]
  },
  {
    id: 3,
    title: "LINC Summer Program",
    organization: "Golden Gate National Parks Conservancy",
    industry: "Civic & Government",
    commitment: "Part-time",
    isPaid: true,
    location: "San Francisco / Marin, CA",
    description: "Linking Individuals to their Natural Community (LINC) is a 6-week summer program where teens work on trail building, habitat restoration, and environmental justice.",
    link: "https://www.parksconservancy.org/programs/linc",
    tags: ["Environmental", "Outdoors", "Conservation"]
  },
  {
    id: 4,
    title: "Valley Water Summer Internship",
    organization: "Santa Clara Valley Water District",
    industry: "Civic & Government",
    commitment: "Full-time",
    isPaid: true,
    location: "San Jose, CA",
    description: "Gain hands-on experience in water resource management, engineering, IT, and public affairs. Great for students interested in public infrastructure.",
    link: "https://www.valleywater.org/careers/internships",
    tags: ["Infrastructure", "Public Utility", "Engineering"]
  },
  {
    id: 5,
    title: "Youth MOJO",
    organization: "Chinese Progressive Association",
    industry: "Civic & Government",
    commitment: "Part-time",
    isPaid: false,
    location: "San Francisco, CA",
    description: "Develops leadership, communication, advocacy, and organizing skills with a focus on social issues such as housing, education justice, and workers' rights.",
    link: "https://cpasf.org/youth-mojo/",
    tags: ["Social Justice", "Advocacy", "Leadership"]
  },

  // --- HEALTHCARE & MEDICINE ---
  {
    id: 6,
    title: "KP LAUNCH Summer Internship",
    organization: "Kaiser Permanente",
    industry: "Healthcare & Medicine",
    commitment: "Full-time",
    isPaid: true,
    location: "Various (Bay Area)",
    description: "Provides diverse young people with paid summer work experience in healthcare fields, including clinical shadowing, admin, and healthcare IT.",
    link: "https://kplaunch.kaiserpermanente.org/",
    tags: ["Hospital", "Admin", "Shadowing"]
  },
  {
    id: 7,
    title: "Stanford SIMR Program",
    organization: "Stanford University",
    industry: "Healthcare & Medicine",
    commitment: "Full-time",
    isPaid: false, // Offers stipends based on need
    location: "Stanford, CA",
    description: "An eight-week commuter research experience for high school juniors and seniors interested in biomedical science. Work in an active research lab under graduate researchers.",
    link: "https://simr.stanford.edu/",
    tags: ["Biomedical", "Research", "Lab Experience"]
  },
  {
    id: 8,
    title: "UCSF High School Intern Program (HIP)",
    organization: "UC San Francisco",
    industry: "Healthcare & Medicine",
    commitment: "Full-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "An 8-week summer internship allowing students to gain experience in biomedical research. Work directly in UCSF laboratories.",
    link: "https://sep.ucsf.edu",
    tags: ["STEM", "Research", "SFUSD Priority"]
  },
  {
    id: 9,
    title: "Gladstone Summer Scholars",
    organization: "Gladstone Institutes",
    industry: "Healthcare & Medicine",
    commitment: "Full-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "Highly competitive program where students work on real-world biomedical research projects in virology, immunology, and cardiovascular disease.",
    link: "https://gladstone.org/training/summer-scholars",
    tags: ["Genetics", "Virology", "Lab Research"]
  },
  {
    id: 10,
    title: "Buck Institute Summer Scholar Program",
    organization: "Buck Institute for Research on Aging",
    industry: "Healthcare & Medicine",
    commitment: "Full-time",
    isPaid: true,
    location: "Novato, CA",
    description: "A chance for high school and college students to investigate insights into the critical molecular and biological drivers of aging.",
    link: "https://www.buckinstitute.org/education/internships/",
    tags: ["Aging Research", "Biology", "North Bay"]
  },
  {
    id: 11,
    title: "FACES for the Future",
    organization: "FACES Coalition",
    industry: "Healthcare & Medicine",
    commitment: "Part-time",
    isPaid: false,
    location: "Oakland / SF / Hayward",
    description: "Provides medical clinical rotations, wellness training, and academic support for students interested in entering the healthcare workforce.",
    link: "https://facesforthefuture.org/",
    tags: ["Clinical", "Public Health", "Rotations"]
  },

  // --- TECHNOLOGY & ENGINEERING ---
  {
    id: 12,
    title: "NASA Ames OSTEM Internship",
    organization: "NASA",
    industry: "Technology",
    commitment: "Full-time",
    isPaid: true,
    location: "Mountain View, CA",
    description: "Work alongside NASA scientists and engineers on projects related to aeronautics, space technology, and Earth science.",
    link: "https://intern.nasa.gov/",
    tags: ["Aerospace", "Space", "Engineering"]
  },
  {
    id: 13,
    title: "Meta Summer Academy Internship",
    organization: "Meta",
    industry: "Technology",
    commitment: "Full-time",
    isPaid: true,
    location: "Menlo Park, CA",
    description: "Externs learn about the day-to-day operations of a major tech company. Throughout the six-week program, students build work experience and bolster tech skills.",
    link: "https://www.metacareers.com/",
    tags: ["Tech", "Coding", "Mentorship"]
  },
  {
    id: 14,
    title: "Sandia National Laboratories Student Internship",
    organization: "Sandia National Laboratories",
    industry: "Technology",
    commitment: "Full-time",
    isPaid: true,
    location: "Livermore, CA",
    description: "Offers high school students hands-on experience in engineering and technical projects, fostering interest in STEM careers with competitive stipends.",
    link: "https://www.sandia.gov/careers/students-postdocs/internships/",
    tags: ["Engineering", "National Lab", "Security"]
  },
  {
    id: 15,
    title: "SLAC Youth Opportunity Program",
    organization: "SLAC National Accelerator Laboratory",
    industry: "Technology",
    commitment: "Full-time",
    isPaid: true,
    location: "Menlo Park, CA",
    description: "Summer employment for high school students to work in scientific research, IT, engineering, and administrative functions at the accelerator lab.",
    link: "https://careers.slac.stanford.edu/early-career-programs",
    tags: ["Physics", "Accelerator", "Stanford"]
  },
  {
    id: 16,
    title: "Girls Who Code Summer Immersion",
    organization: "Girls Who Code",
    industry: "Technology",
    commitment: "Part-time",
    isPaid: false, // Offers needs-based grants
    location: "Virtual (Bay Area Focus)",
    description: "Free 2-week virtual program for girls and non-binary students to learn coding (game design, UX, Python) with Bay Area corporate partners.",
    link: "https://girlswhocode.com/",
    tags: ["Coding", "Women in Tech", "Remote"]
  },

  // --- EDUCATION & STEM ---
  {
    id: 17,
    title: "Exploratorium High School Explainer Internship",
    organization: "The Exploratorium",
    industry: "Education & STEM",
    commitment: "Part-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "Assist in engaging visitors, enhancing public speaking skills, and gaining hands-on experience in science communication at one of SF's premier science museums.",
    link: "https://explainers.exploratorium.edu/highschool/",
    tags: ["Museum", "Science", "Public Speaking"]
  },
  {
    id: 18,
    title: "Careers in Science (CiS) Intern Program",
    organization: "California Academy of Sciences",
    industry: "Education & STEM",
    commitment: "Part-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "A multi-year, paid program running after school and on weekends (with summer hours) where you contribute to scientific research and public education initiatives.",
    link: "https://www.calacademy.org/careers-in-science-cis-intern-program",
    tags: ["Museum", "Research", "Multi-year"]
  },
  {
    id: 19,
    title: "Experiences in Research (EIR)",
    organization: "Berkeley Lab",
    industry: "Education & STEM",
    commitment: "Full-time",
    isPaid: false,
    location: "Berkeley, CA",
    description: "Summer internships for students to gain hands-on experience with professionals at Berkeley Lab. Work directly on cutting-edge STEM projects.",
    link: "https://k12education.lbl.gov/programs/high-school",
    tags: ["Research", "STEM", "National Lab"]
  },
  {
    id: 20,
    title: "Stanford Earth Young Investigators",
    organization: "Stanford School of Earth",
    industry: "Education & STEM",
    commitment: "Part-time",
    isPaid: false,
    location: "Stanford, CA",
    description: "Students work in research labs focusing on geology, environmental science, and climate change, learning directly from post-docs and professors.",
    link: "https://earth.stanford.edu/outreach/high-school",
    tags: ["Climate", "Geology", "Environment"]
  },
  {
    id: 21,
    title: "Galaxy Explorers Internship",
    organization: "Chabot Space & Science Center",
    industry: "Education & STEM",
    commitment: "Part-time",
    isPaid: false,
    location: "Oakland, CA",
    description: "Engages students in science education and outreach, developing skills in communication and astronomy while working alongside museum educators.",
    link: "https://chabotspace.org/education/galaxy-explorers/",
    tags: ["Astronomy", "Volunteer", "Space"]
  },
  {
    id: 22,
    title: "Teen Interns",
    organization: "Lawrence Hall of Science",
    industry: "Education & STEM",
    commitment: "Part-time",
    isPaid: false, // Volunteer but counts for school hours
    location: "Berkeley, CA",
    description: "Assist educators in facilitating science camps for younger children. Great for students interested in education, teaching, and general sciences.",
    link: "https://lawrencehallofscience.org/visit/volunteer/",
    tags: ["Teaching", "Camp Counselor", "Science"]
  },

  // --- BUSINESS & LEADERSHIP ---
  {
    id: 23,
    title: "Bank of America Student Leaders",
    organization: "Bank of America",
    industry: "Business & Leadership",
    commitment: "Full-time",
    isPaid: true,
    location: "Various (Bay Area)",
    description: "An 8-week paid summer internship with a local nonprofit organization, culminating in a week-long all-expenses-paid trip to Washington D.C. for a leadership summit.",
    link: "https://about.bankofamerica.com/en/making-an-impact/student-leaders",
    tags: ["Finance", "Non-profit", "National Summit"]
  },
  {
    id: 24,
    title: "Enterprise for Youth Job Readiness & Internship",
    organization: "Enterprise for Youth",
    industry: "Business & Leadership",
    commitment: "Part-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "After completing a job-readiness program, students are placed in paid internships across various sectors (business, tech, retail, medical) in SF.",
    link: "https://www.enterpriseforyouth.org/",
    tags: ["Career Prep", "First Job", "Networking"]
  },

  // --- ARTS & DESIGN ---
  {
    id: 25,
    title: "Art Speak Internship",
    organization: "Asian Art Museum",
    industry: "Arts & Design",
    commitment: "Part-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "Discover Asia's art and cultural traditions, connect with peers, and gain exposure to the Bay Area art scene through workshops and meeting local artists.",
    link: "https://asianart.org/museum-blog/art-speak/",
    tags: ["Art History", "Cultural", "Museum"]
  },
  {
    id: 26,
    title: "SFMOMA Teen Summer Guides",
    organization: "SFMOMA",
    industry: "Arts & Design",
    commitment: "Part-time",
    isPaid: true,
    location: "San Francisco, CA",
    description: "Teens learn about contemporary art, develop public speaking skills, and lead interactive tours and activities for museum visitors over the summer.",
    link: "https://www.sfmoma.org/",
    tags: ["Modern Art", "Tours", "Public Speaking"]
  },
  {
    id: 27,
    title: "Berkeley Rep Teen Council",
    organization: "Berkeley Repertory Theatre",
    industry: "Arts & Design",
    commitment: "Part-time",
    isPaid: false,
    location: "Berkeley, CA",
    description: "While running year-round, summer intensives allow students to learn about theatrical production, arts administration, and stage management.",
    link: "https://www.berkeleyrep.org/education/teens/",
    tags: ["Theater", "Performing Arts", "Management"]
  }
];

const INDUSTRIES = [
  "All", 
  "Healthcare & Medicine", 
  "Technology", 
  "Business & Leadership", 
  "Arts & Design", 
  "Civic & Government", 
  "Education & STEM"
];
const COMMITMENTS = ["All", "Full-time", "Part-time"];

export default function App() {
  const [selectedIndustry, setSelectedIndustry] = useState("All");
  const [selectedCommitment, setSelectedCommitment] = useState("All");
  const [requirePaid, setRequirePaid] = useState(false);
  const [selectedLocation, setSelectedLocation] = useState("All");

  const LOCATIONS = useMemo(() => {
    // Some locations have slashes (e.g., "SF / Marin, CA"), let's just pull unique raw strings
    const locs = Array.from(new Set(INTERNSHIP_DATA.map(i => i.location)));
    return ["All", ...locs.sort()];
  }, []);

  // Filter Logic
  const filteredInternships = useMemo(() => {
    return INTERNSHIP_DATA.filter((internship) => {
      const industryMatch = selectedIndustry === "All" || internship.industry === selectedIndustry;
      const commitmentMatch = selectedCommitment === "All" || internship.commitment === selectedCommitment;
      const paidMatch = requirePaid ? internship.isPaid : true;
      const locationMatch = selectedLocation === "All" || internship.location === selectedLocation;
      
      return industryMatch && commitmentMatch && paidMatch && locationMatch;
    });
  }, [selectedIndustry, selectedCommitment, requirePaid, selectedLocation]);

  const getIndustryIcon = (industry) => {
    switch (industry) {
      case "Healthcare & Medicine": return <HeartPulse className="w-5 h-5" />;
      case "Technology": return <Building className="w-5 h-5" />;
      case "Arts & Design": return <Palette className="w-5 h-5" />;
      case "Civic & Government": return <Briefcase className="w-5 h-5" />;
      case "Education & STEM": return <GraduationCap className="w-5 h-5" />;
      case "Business & Leadership": return <Building className="w-5 h-5 text-indigo-600" />;
      default: return <Briefcase className="w-5 h-5" />;
    }
  };

  return (
    <div className="min-h-screen bg-gray-50 text-gray-800 font-sans selection:bg-blue-200">
      {/* Header */}
      <header className="bg-blue-900 text-white py-12 px-6 shadow-md">
        <div className="max-w-5xl mx-auto">
          <h1 className="text-4xl md:text-5xl font-bold mb-4 tracking-tight">Bay Area Summer Internship Matcher</h1>
          <p className="text-blue-100 text-lg md:text-xl max-w-2xl">
            A tool for rising high school seniors. Filter by your interests and availability to find legitimate summer programs, research opportunities, and paid internships in the San Francisco Bay Area.
          </p>
        </div>
      </header>

      <main className="max-w-5xl mx-auto px-6 py-8 flex flex-col md:flex-row gap-8">
        
        {/* Filters Sidebar */}
        <aside className="w-full md:w-1/3 flex-shrink-0 space-y-8 bg-white p-6 rounded-2xl shadow-sm border border-gray-100 h-fit sticky top-6">
          <div>
            <h2 className="text-lg font-semibold mb-4 border-b pb-2 flex items-center gap-2">
              <MapPin className="w-5 h-5 text-blue-600" /> My Preferences
            </h2>
            
            {/* Industry Filter */}
            <div className="mb-6">
              <label className="block text-sm font-medium text-gray-700 mb-2">Interest / Field</label>
              <select 
                className="w-full bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block p-3 cursor-pointer outline-none transition-colors"
                value={selectedIndustry}
                onChange={(e) => setSelectedIndustry(e.target.value)}
              >
                {INDUSTRIES.map(ind => (
                  <option key={ind} value={ind}>{ind}</option>
                ))}
              </select>
            </div>

            {/* Location Filter */}
            <div className="mb-6">
              <label className="block text-sm font-medium text-gray-700 mb-2">City / Location</label>
              <select 
                className="w-full bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block p-3 cursor-pointer outline-none transition-colors"
                value={selectedLocation}
                onChange={(e) => setSelectedLocation(e.target.value)}
              >
                {LOCATIONS.map(loc => (
                  <option key={loc} value={loc}>{loc}</option>
                ))}
              </select>
            </div>

            {/* Commitment Filter */}
            <div className="mb-6">
              <label className="block text-sm font-medium text-gray-700 mb-2">Time Commitment</label>
              <div className="flex flex-wrap gap-2">
                {COMMITMENTS.map(commit => (
                  <button
                    key={commit}
                    onClick={() => setSelectedCommitment(commit)}
                    className={`px-4 py-2 rounded-full text-sm font-medium transition-colors border ${
                      selectedCommitment === commit 
                        ? 'bg-blue-600 text-white border-blue-600' 
                        : 'bg-white text-gray-600 border-gray-300 hover:bg-gray-50'
                    }`}
                  >
                    {commit}
                  </button>
                ))}
              </div>
            </div>

            {/* Paid Filter */}
            <div className="mb-2">
              <label className="flex items-center gap-3 cursor-pointer bg-green-50 p-3 rounded-lg border border-green-100 hover:bg-green-100 transition-colors">
                <div className="relative flex items-center">
                  <input 
                    type="checkbox" 
                    className="w-5 h-5 text-green-600 bg-white border-gray-300 rounded focus:ring-green-500 focus:ring-2 cursor-pointer"
                    checked={requirePaid}
                    onChange={(e) => setRequirePaid(e.target.checked)}
                  />
                </div>
                <span className="text-sm font-medium text-green-800 flex items-center gap-1">
                  <DollarSign className="w-4 h-4" /> Must be a paid opportunity
                </span>
              </label>
            </div>
          </div>
          
          <div className="bg-blue-50 rounded-xl p-4 border border-blue-100 text-sm text-blue-800">
            <strong>Counselor's Note:</strong> Application deadlines typically range from January to March for Summer programs. Make sure to check the specific program sites early!
          </div>
        </aside>

        {/* Results Area */}
        <section className="w-full md:w-2/3">
          <div className="flex justify-between items-end mb-6">
            <h2 className="text-2xl font-bold text-gray-800">
              Matched Programs
            </h2>
            <span className="text-sm font-medium text-gray-500 bg-gray-200 px-3 py-1 rounded-full">
              {filteredInternships.length} Results
            </span>
          </div>

          <div className="space-y-5">
            {filteredInternships.length > 0 ? (
              filteredInternships.map((internship) => (
                <div key={internship.id} className="bg-white rounded-2xl p-6 shadow-sm border border-gray-200 hover:shadow-md transition-shadow group">
                  <div className="flex justify-between items-start mb-3">
                    <div>
                      <div className="flex items-center gap-2 mb-1 text-sm font-medium text-blue-600">
                        {getIndustryIcon(internship.industry)}
                        {internship.industry}
                      </div>
                      <h3 className="text-xl font-bold text-gray-900 group-hover:text-blue-700 transition-colors">
                        {internship.title}
                      </h3>
                      <p className="text-gray-600 font-medium">{internship.organization}</p>
                    </div>
                    {internship.isPaid && (
                      <span className="bg-green-100 text-green-800 text-xs font-bold px-3 py-1 rounded-full flex items-center gap-1">
                        <DollarSign className="w-3 h-3" /> PAID
                      </span>
                    )}
                  </div>
                  
                  <p className="text-gray-600 text-sm mt-3 mb-4 leading-relaxed">
                    {internship.description}
                  </p>
                  
                  <div className="flex flex-wrap items-center gap-4 text-sm text-gray-500 mb-5">
                    <div className="flex items-center gap-1.5 bg-gray-50 px-2.5 py-1 rounded-md border border-gray-100">
                      <MapPin className="w-4 h-4" /> {internship.location}
                    </div>
                    <div className="flex items-center gap-1.5 bg-gray-50 px-2.5 py-1 rounded-md border border-gray-100">
                      <Clock className="w-4 h-4" /> {internship.commitment}
                    </div>
                  </div>

                  <div className="flex flex-wrap items-center justify-between gap-4 pt-4 border-t border-gray-100">
                    <div className="flex flex-wrap gap-2">
                      {internship.tags.map(tag => (
                        <span key={tag} className="text-xs font-medium text-gray-500 bg-gray-100 px-2 py-1 rounded">
                          #{tag}
                        </span>
                      ))}
                    </div>
                    <a 
                      href={internship.link} 
                      target="_blank" 
                      rel="noreferrer"
                      className="inline-flex items-center gap-2 text-sm font-semibold text-white bg-blue-600 hover:bg-blue-700 px-4 py-2 rounded-lg transition-colors"
                    >
                      View Program <ExternalLink className="w-4 h-4" />
                    </a>
                  </div>
                </div>
              ))
            ) : (
              <div className="bg-white rounded-2xl p-12 text-center border border-dashed border-gray-300">
                <div className="w-16 h-16 bg-gray-100 text-gray-400 rounded-full flex items-center justify-center mx-auto mb-4">
                  <Briefcase className="w-8 h-8" />
                </div>
                <h3 className="text-lg font-bold text-gray-900 mb-2">No exact matches found</h3>
                <p className="text-gray-500 max-w-sm mx-auto">
                  Try adjusting your filters. Some amazing opportunities might be hidden because they are part-time or unpaid.
                </p>
                <button 
                  onClick={() => {
                    setSelectedIndustry("All");
                    setSelectedCommitment("All");
                    setRequirePaid(false);
                    setSelectedLocation("All");
                  }}
                  className="mt-6 text-blue-600 font-semibold hover:underline"
                >
                  Clear all filters
                </button>
              </div>
            )}
          </div>
        </section>
      </main>
    </div>
  );
}
