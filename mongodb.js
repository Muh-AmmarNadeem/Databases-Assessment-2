use stem_history_nosql;

db.scientists.insertMany([
  {
    scientist_name: "Augusta Ada King (Lovelace)",
    country_of_birth: "Britain",
    birth_year: 1815,
    death_year: 1852,
    description: "First published computer algorithm.",
    area: ["Mathematics", "Computing"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Mary Cartwright",
    country_of_birth: "Britain",
    birth_year: 1900,
    death_year: 1998,
    description: "Chaos Theory and differential equations.",
    area: ["Mathematics"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Rosalind Franklin",
    country_of_birth: "Britain",
    birth_year: 1920,
    death_year: 1958,
    description: "X ray crystallography; DNA structure.",
    area: ["Biology", "Physics"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Hertha Ayrton",
    country_of_birth: "Britain",
    birth_year: 1854,
    death_year: 1923,
    description: "Electric arcs; first female IEE member.",
    area: ["Engineer", "Mathematics", "Physics"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Dorothy Hodgkin",
    country_of_birth: "Britain",
    birth_year: 1910,
    death_year: 1994,
    description: "Nobel Chemistry; vitamin B12, insulin.",
    area: ["Biology", "Chemistry"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Hypatia Alexandria",
    country_of_birth: "Egypt",
    birth_year: 360,
    death_year: 415,
    description: "Mathematician and astronomer.",
    area: ["Mathematics", "Astronomy"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Émilie du Châtelet",
    country_of_birth: "France",
    birth_year: 1706,
    death_year: 1749,
    description: "Translated Newton's Principia; energy conservation.",
    area: ["Mathematics", "Physics"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Marie-Sophie Germain",
    country_of_birth: "France",
    birth_year: 1776,
    death_year: 1831,
    description: "Number theory; Fermat's last theorem.",
    area: ["Mathematics", "Physics"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Irène Joliot-Curie",
    country_of_birth: "France",
    birth_year: 1897,
    death_year: 1956,
    description: "Artificial radioactivity; nuclear fission.",
    area: ["Chemistry", "Physics"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Yvonne Choquet-Bruhat",
    country_of_birth: "France",
    birth_year: 1923,
    death_year: null,
    description: "Einstein equations; supergravity.",
    area: ["Mathematics", "Physics"],
    worked_for_nasa: false,
    worked_with_einstein: true
  },
  {
    scientist_name: "Emmy Noether",
    country_of_birth: "Germany",
    birth_year: 1882,
    death_year: 1935,
    description: "Noether's theorem; symmetry and conservation.",
    area: ["Mathematics", "Physics"],
    worked_for_nasa: false,
    worked_with_einstein: true
  },
  {
    scientist_name: "Ida Noddack",
    country_of_birth: "Germany",
    birth_year: 1896,
    death_year: 1978,
    description: "First proposed nuclear fission.",
    area: ["Chemistry", "Physics"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Maria Goeppert Mayer",
    country_of_birth: "Germany",
    birth_year: 1906,
    death_year: 1972,
    description: "Nuclear shell model; Nobel Physics.",
    area: ["Physics"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Maria Gaetana Agnesi",
    country_of_birth: "Italy",
    birth_year: 1718,
    death_year: 1799,
    description: "First woman mathematics professor.",
    area: ["Mathematics"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Fumiko Yonezawa",
    country_of_birth: "Japan",
    birth_year: 1938,
    death_year: 2019,
    description: "Amorphous semiconductors; President of Physics Society Japan.",
    area: ["Physics", "Computing"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Marie Skłodowska Curie",
    country_of_birth: "Poland",
    birth_year: 1867,
    death_year: 1934,
    description: "Radioactivity; discovered radium and polonium.",
    area: ["Physics", "Chemistry"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Julia Lermontova",
    country_of_birth: "Russia",
    birth_year: 1846,
    death_year: 1919,
    description: "First Russian woman doctorate in chemistry.",
    area: ["Chemistry"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Mileva Marić",
    country_of_birth: "Serbia",
    birth_year: 1875,
    death_year: 1948,
    description: "Collaborated with Einstein on relativity.",
    area: ["Mathematics", "Physics"],
    worked_for_nasa: false,
    worked_with_einstein: true
  },
  {
    scientist_name: "Sophia Brahe",
    country_of_birth: "Sweden",
    birth_year: 1559,
    death_year: 1643,
    description: "Astronomical observations with Tycho Brahe.",
    area: ["Astronomy", "Chemistry", "Medicine"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Maria Christina Bruhn",
    country_of_birth: "Sweden",
    birth_year: 1732,
    death_year: 1808,
    description: "Invented safe artillery canisters.",
    area: ["Chemistry"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Grace Hopper",
    country_of_birth: "USA",
    birth_year: 1906,
    death_year: 1992,
    description: "COBOL; linker; debugging pioneer.",
    area: ["Computing"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Stephanie Kwolek",
    country_of_birth: "USA",
    birth_year: 1923,
    death_year: 2014,
    description: "Inventor of Kevlar.",
    area: ["Chemistry"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Katherine Johnson",
    country_of_birth: "USA",
    birth_year: 1918,
    death_year: 2020,
    description: "NASA orbital mechanics; Apollo missions.",
    area: ["Mathematics", "Aerospace"],
    worked_for_nasa: true,
    worked_with_einstein: false
  },
  {
    scientist_name: "Mary Jackson",
    country_of_birth: "USA",
    birth_year: 1921,
    death_year: 2005,
    description: "NASA's first Black female engineer.",
    area: ["Mathematics", "Aerospace"],
    worked_for_nasa: true,
    worked_with_einstein: false
  },
  {
    scientist_name: "Sofya Kovalevskaya",
    country_of_birth: "Russia",
    birth_year: 1850,
    death_year: 1891,
    description: "Cauchy Kovalevskaya theorem.",
    area: ["Mathematics"],
    worked_for_nasa: false,
    worked_with_einstein: false
  },
  {
    scientist_name: "Maryam Mirzakhani",
    country_of_birth: "Iran",
    birth_year: 1977,
    death_year: 2017,
    description: "Fields Medal; Riemann surfaces.",
    area: ["Mathematics"],
    worked_for_nasa: false,
    worked_with_einstein: false
  }
]);

db.events.insertMany([
  {
    event_name: "NASA's Hidden Figures: A Tribute",
    speaker: "Dr. Margot Shetterly",
    event_datetime: new Date("2026-06-15T14:00:00"),
    max_attendees: 100,
    requires_ticket: true,
    room: {
      name: "The Lovelace Suite",
      type: "Lecture room"
    },
    topics: ["Katherine Johnson", "Mary Jackson"]
  },
  {
    event_name: "The Future of Computing",
    speaker: "Prof. Elizabeth Adams",
    event_datetime: new Date("2026-07-10T18:30:00"),
    max_attendees: 200,
    requires_ticket: false,
    room: {
      name: "STEM Grand Hall",
      type: "Event room"
    },
    topics: ["Augusta Ada King (Lovelace)", "Grace Hopper"]
  }
]);

db.bookings.insertOne({
  event_name: "NASA's Hidden Figures: A Tribute",
  attendee_name: "John Doe",
  number_of_tickets: 2,
  booking_datetime: new Date()
});

// Q1. List all historical figures born in France
db.scientists.find({ country_of_birth: "France" }, { scientist_name: 1, _id: 0 });

// Q2. List all historical figures that contributed to Computing
db.scientists.find({ area: "Computing" }, { scientist_name: 1, _id: 0 });

// Q3. List all historical figures that contributed to more than 1 field
db.scientists.find({ $expr: { $gt: [{ $size: "$area" }, 1] } }, { scientist_name: 1, _id: 0 });

// Q4. Mary Jackson's death update
db.scientists.updateOne({ scientist_name: "Mary Jackson" }, { $set: { death_year: 2005 } });

// Q5. List all historical figures who died before they were 40
db.scientists.aggregate([
  { $match: { death_year: { $ne: null } } },
  { $project: { scientist_name: 1, age: { $subtract: ["$death_year", "$birth_year"] } } },
  { $match: { age: { $lt: 40 } } }
]);

// Q6. Which countries have the most historical figures listed
db.scientists.aggregate([
  { $group: { _id: "$country_of_birth", totalCount: { $sum: 1 } } },
  { $sort: { totalCount: -1 } }
]);

// Q7. Are any historical figures still alive?
db.scientists.find({ death_year: null }, { scientist_name: 1, _id: 0 });

// Q8. Which historical figures worked for NASA
db.scientists.find({ worked_for_nasa: true }, { scientist_name: 1, _id: 0 });

// Q9. Which historical figures worked with Einstein?
db.scientists.find({ worked_with_einstein: true }, { scientist_name: 1, _id: 0 });

// Q10. Which countries have the most fields of research contributions
db.scientists.aggregate([
  { $unwind: "$area" },
  { $group: { _id: "$country_of_birth", uniqueFields: { $addToSet: "$area" } } },
  { $project: { _id: 1, fieldCount: { $size: "$uniqueFields" } } },
  { $sort: { fieldCount: -1 } }
]);