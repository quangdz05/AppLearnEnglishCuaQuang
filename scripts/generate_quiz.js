// Script to generate ~1000 English vocabulary quiz questions
const fs = require('fs');
const path = require('path');

// Word bank with meanings, synonyms, antonyms
const wordBank = [
  // --- COMMON VERBS & ADJECTIVES (A1-B1) ---
  { word: "abandon", meaning: "to leave permanently", syn: "desert", ant: "keep", ex: "They had to ___ their home during the storm." },
  { word: "achieve", meaning: "to succeed in reaching a goal", syn: "accomplish", ant: "fail", ex: "She worked hard to ___ her dream." },
  { word: "adapt", meaning: "to change to suit new conditions", syn: "adjust", ant: "resist", ex: "Animals ___ to their environment." },
  { word: "admit", meaning: "to accept something is true", syn: "acknowledge", ant: "deny", ex: "He had to ___ his mistake." },
  { word: "afford", meaning: "to have enough money for", syn: "manage", ant: "lack", ex: "I can't ___ a new car right now." },
  { word: "agree", meaning: "to have the same opinion", syn: "concur", ant: "disagree", ex: "We all ___ on the plan." },
  { word: "allow", meaning: "to give permission", syn: "permit", ant: "forbid", ex: "The teacher doesn't ___ phones in class." },
  { word: "announce", meaning: "to make something known publicly", syn: "declare", ant: "conceal", ex: "The company will ___ the results today." },
  { word: "appear", meaning: "to come into sight", syn: "emerge", ant: "disappear", ex: "Stars ___ in the night sky." },
  { word: "apply", meaning: "to make a formal request", syn: "submit", ant: "withdraw", ex: "I want to ___ for this scholarship." },
  { word: "approve", meaning: "to accept or agree to", syn: "endorse", ant: "reject", ex: "The board will ___ the budget." },
  { word: "argue", meaning: "to give reasons for or against", syn: "debate", ant: "agree", ex: "They always ___ about politics." },
  { word: "arrange", meaning: "to put in order or plan", syn: "organize", ant: "disrupt", ex: "Please ___ a meeting for Monday." },
  { word: "arrive", meaning: "to reach a destination", syn: "reach", ant: "depart", ex: "The train will ___ at 3 PM." },
  { word: "assist", meaning: "to help someone", syn: "aid", ant: "hinder", ex: "Can you ___ me with this task?" },
  { word: "assume", meaning: "to accept as true without proof", syn: "presume", ant: "doubt", ex: "Don't ___ you know the answer." },
  { word: "attach", meaning: "to join or connect", syn: "fasten", ant: "detach", ex: "Please ___ the file to your email." },
  { word: "attempt", meaning: "to try to do something", syn: "try", ant: "abandon", ex: "She will ___ the exam again." },
  { word: "attend", meaning: "to be present at", syn: "participate", ant: "skip", ex: "I need to ___ the conference." },
  { word: "attract", meaning: "to draw interest or attention", syn: "appeal", ant: "repel", ex: "Bright colors ___ butterflies." },
  { word: "avoid", meaning: "to keep away from", syn: "evade", ant: "confront", ex: "Try to ___ junk food." },
  { word: "bear", meaning: "to tolerate or endure", syn: "endure", ant: "surrender", ex: "I can't ___ the noise anymore." },
  { word: "behave", meaning: "to act in a certain way", syn: "conduct", ant: "misbehave", ex: "Please ___ politely in public." },
  { word: "believe", meaning: "to accept as true", syn: "trust", ant: "doubt", ex: "I ___ you can do it." },
  { word: "belong", meaning: "to be the property of", syn: "own", ant: "disown", ex: "This book doesn't ___ to me." },
  { word: "blame", meaning: "to say someone is responsible", syn: "accuse", ant: "praise", ex: "Don't ___ others for your mistakes." },
  { word: "borrow", meaning: "to take temporarily", syn: "loan", ant: "lend", ex: "Can I ___ your pen?" },
  { word: "breathe", meaning: "to take air into the lungs", syn: "inhale", ant: "suffocate", ex: "Just relax and ___ deeply." },
  { word: "broadcast", meaning: "to send out a program on TV/radio", syn: "transmit", ant: "receive", ex: "They ___ the news every evening." },
  { word: "build", meaning: "to construct something", syn: "construct", ant: "demolish", ex: "They plan to ___ a new school." },
  // --- MORE VERBS (B1-B2) ---
  { word: "calculate", meaning: "to determine by math", syn: "compute", ant: "estimate", ex: "Please ___ the total cost." },
  { word: "capture", meaning: "to catch or take by force", syn: "seize", ant: "release", ex: "The police managed to ___ the thief." },
  { word: "celebrate", meaning: "to mark a special occasion", syn: "commemorate", ant: "ignore", ex: "We ___ birthdays with a cake." },
  { word: "challenge", meaning: "to test someone's abilities", syn: "dare", ant: "support", ex: "This project will ___ your skills." },
  { word: "claim", meaning: "to state something is true", syn: "assert", ant: "deny", ex: "He ___ to be an expert." },
  { word: "clarify", meaning: "to make easier to understand", syn: "explain", ant: "confuse", ex: "Can you ___ this paragraph?" },
  { word: "collapse", meaning: "to fall down suddenly", syn: "crumble", ant: "stand", ex: "The old building might ___." },
  { word: "combine", meaning: "to join together", syn: "merge", ant: "separate", ex: "Let's ___ our ideas." },
  { word: "commit", meaning: "to pledge or carry out", syn: "dedicate", ant: "neglect", ex: "You must ___ to the plan." },
  { word: "communicate", meaning: "to share information", syn: "convey", ant: "withhold", ex: "It's important to ___ clearly." },
  { word: "compare", meaning: "to examine similarities", syn: "contrast", ant: "ignore", ex: "Let's ___ the two products." },
  { word: "compete", meaning: "to try to win against others", syn: "rival", ant: "cooperate", ex: "Teams ___ for the championship." },
  { word: "complain", meaning: "to express dissatisfaction", syn: "protest", ant: "praise", ex: "Customers often ___ about delays." },
  { word: "concentrate", meaning: "to focus attention", syn: "focus", ant: "distract", ex: "I need to ___ on my work." },
  { word: "conclude", meaning: "to bring to an end", syn: "finish", ant: "begin", ex: "Let me ___ with a summary." },
  { word: "confuse", meaning: "to make unclear or puzzled", syn: "bewilder", ant: "clarify", ex: "The instructions ___ many people." },
  { word: "connect", meaning: "to join or link together", syn: "link", ant: "disconnect", ex: "This bridge ___ two islands." },
  { word: "consider", meaning: "to think carefully about", syn: "ponder", ant: "ignore", ex: "We should ___ all options." },
  { word: "consist", meaning: "to be made up of", syn: "comprise", ant: "exclude", ex: "The team ___ of five members." },
  { word: "consume", meaning: "to eat, drink, or use up", syn: "devour", ant: "produce", ex: "Humans ___ too much plastic." },
  { word: "contain", meaning: "to hold inside", syn: "include", ant: "exclude", ex: "This box ___ fragile items." },
  { word: "contribute", meaning: "to give to a common purpose", syn: "donate", ant: "withhold", ex: "Everyone should ___ to the project." },
  { word: "convince", meaning: "to make someone believe", syn: "persuade", ant: "discourage", ex: "She tried to ___ him to stay." },
  { word: "cooperate", meaning: "to work together", syn: "collaborate", ant: "compete", ex: "The two countries ___ on trade." },
  { word: "create", meaning: "to make something new", syn: "produce", ant: "destroy", ex: "Artists ___ beautiful works." },
  { word: "criticize", meaning: "to express disapproval", syn: "judge", ant: "praise", ex: "Don't ___ without offering solutions." },
  { word: "decrease", meaning: "to make or become smaller", syn: "reduce", ant: "increase", ex: "Sales ___ during the off-season." },
  { word: "defend", meaning: "to protect from attack", syn: "protect", ant: "attack", ex: "Soldiers ___ the border." },
  { word: "define", meaning: "to state the exact meaning", syn: "describe", ant: "obscure", ex: "How do you ___ success?" },
  { word: "delay", meaning: "to make late or postpone", syn: "postpone", ant: "accelerate", ex: "Rain might ___ the match." },
  // --- ADJECTIVES ---
  { word: "accurate", meaning: "correct and exact", syn: "precise", ant: "inaccurate", ex: "The report must be ___." },
  { word: "adequate", meaning: "enough or satisfactory", syn: "sufficient", ant: "inadequate", ex: "The food supply is ___." },
  { word: "ambitious", meaning: "having a strong desire to succeed", syn: "driven", ant: "lazy", ex: "She is very ___ in her career." },
  { word: "ancient", meaning: "very old", syn: "antique", ant: "modern", ex: "They explored ___ ruins." },
  { word: "anxious", meaning: "feeling worried or nervous", syn: "nervous", ant: "calm", ex: "He felt ___ before the exam." },
  { word: "apparent", meaning: "clearly visible or obvious", syn: "obvious", ant: "hidden", ex: "The problem was ___ to everyone." },
  { word: "appropriate", meaning: "suitable for the situation", syn: "fitting", ant: "inappropriate", ex: "Wear ___ clothes for the interview." },
  { word: "aware", meaning: "having knowledge of", syn: "conscious", ant: "unaware", ex: "Are you ___ of the risks?" },
  { word: "beneficial", meaning: "having a good effect", syn: "helpful", ant: "harmful", ex: "Exercise is ___ for health." },
  { word: "bold", meaning: "showing courage", syn: "brave", ant: "timid", ex: "It was a ___ decision." },
  { word: "brief", meaning: "lasting only a short time", syn: "short", ant: "lengthy", ex: "Keep your speech ___." },
  { word: "brilliant", meaning: "very bright or clever", syn: "outstanding", ant: "dull", ex: "She has a ___ mind." },
  { word: "broad", meaning: "wide in extent", syn: "wide", ant: "narrow", ex: "The river is very ___." },
  { word: "capable", meaning: "having the ability to do", syn: "competent", ant: "incapable", ex: "She is ___ of leading the team." },
  { word: "cautious", meaning: "careful to avoid danger", syn: "careful", ant: "reckless", ex: "Be ___ when crossing the road." },
  { word: "certain", meaning: "sure or definite", syn: "sure", ant: "uncertain", ex: "I'm ___ about my decision." },
  { word: "complex", meaning: "consisting of many parts", syn: "complicated", ant: "simple", ex: "This is a ___ problem." },
  { word: "confident", meaning: "feeling sure of oneself", syn: "assured", ant: "insecure", ex: "She feels ___ about the test." },
  { word: "conscious", meaning: "aware of one's surroundings", syn: "aware", ant: "unconscious", ex: "He became ___ after surgery." },
  { word: "considerable", meaning: "notably large or important", syn: "significant", ant: "negligible", ex: "There was a ___ delay." },
  { word: "consistent", meaning: "always the same", syn: "steady", ant: "inconsistent", ex: "Quality must be ___." },
  { word: "content", meaning: "satisfied and happy", syn: "satisfied", ant: "discontent", ex: "She felt ___ with her life." },
  { word: "convenient", meaning: "easy and suitable", syn: "handy", ant: "inconvenient", ex: "The store is in a ___ location." },
  { word: "crucial", meaning: "extremely important", syn: "vital", ant: "trivial", ex: "This step is ___ for success." },
  { word: "curious", meaning: "eager to learn or know", syn: "inquisitive", ant: "indifferent", ex: "Children are naturally ___." },
  { word: "decent", meaning: "of an acceptable standard", syn: "respectable", ant: "poor", ex: "He earns a ___ salary." },
  { word: "deliberate", meaning: "done on purpose", syn: "intentional", ant: "accidental", ex: "It was a ___ act." },
  { word: "desperate", meaning: "feeling hopeless", syn: "hopeless", ant: "hopeful", ex: "The situation was ___." },
  { word: "distinct", meaning: "clearly different", syn: "unique", ant: "similar", ex: "Each culture has ___ traditions." },
  { word: "dominant", meaning: "most important or powerful", syn: "leading", ant: "minor", ex: "English is the ___ language in business." },
  { word: "eager", meaning: "wanting very much to do", syn: "enthusiastic", ant: "reluctant", ex: "She was ___ to start the job." },
  { word: "efficient", meaning: "working well without waste", syn: "productive", ant: "wasteful", ex: "This engine is very ___." },
  { word: "elegant", meaning: "graceful and stylish", syn: "graceful", ant: "clumsy", ex: "She wore an ___ dress." },
  { word: "enormous", meaning: "very large in size", syn: "huge", ant: "tiny", ex: "The whale is an ___ creature." },
  { word: "essential", meaning: "absolutely necessary", syn: "vital", ant: "optional", ex: "Water is ___ for life." },
  { word: "evident", meaning: "clearly seen or understood", syn: "obvious", ant: "unclear", ex: "His improvement was ___." },
  { word: "excessive", meaning: "more than necessary", syn: "extreme", ant: "moderate", ex: "___ sugar is bad for health." },
  { word: "familiar", meaning: "well known from experience", syn: "known", ant: "unfamiliar", ex: "The face looked ___ to me." },
  { word: "fierce", meaning: "showing strong aggression", syn: "intense", ant: "gentle", ex: "The competition was ___." },
  { word: "flexible", meaning: "able to bend or change easily", syn: "adaptable", ant: "rigid", ex: "We need a ___ schedule." },
  { word: "fortunate", meaning: "having good luck", syn: "lucky", ant: "unfortunate", ex: "She was ___ to survive." },
  { word: "fragile", meaning: "easily broken", syn: "delicate", ant: "sturdy", ex: "Handle the ___ items carefully." },
  { word: "frequent", meaning: "happening often", syn: "regular", ant: "rare", ex: "She makes ___ visits to the library." },
  { word: "generous", meaning: "willing to give more", syn: "charitable", ant: "selfish", ex: "He is ___ with his time." },
  { word: "genuine", meaning: "truly what it seems to be", syn: "authentic", ant: "fake", ex: "This is a ___ leather bag." },
  { word: "gradual", meaning: "happening slowly over time", syn: "steady", ant: "sudden", ex: "There was a ___ improvement." },
  { word: "grateful", meaning: "feeling thankful", syn: "thankful", ant: "ungrateful", ex: "I am ___ for your help." },
  { word: "harsh", meaning: "severe or cruel", syn: "severe", ant: "mild", ex: "The winter was very ___." },
  { word: "hesitant", meaning: "unsure or slow to act", syn: "reluctant", ant: "decisive", ex: "She was ___ to speak up." },
  { word: "honest", meaning: "telling the truth", syn: "truthful", ant: "dishonest", ex: "He gave an ___ answer." },
  { word: "hostile", meaning: "unfriendly or aggressive", syn: "aggressive", ant: "friendly", ex: "The crowd turned ___." },
  { word: "humble", meaning: "not proud or arrogant", syn: "modest", ant: "arrogant", ex: "He remained ___ despite fame." },
  { word: "ideal", meaning: "perfect or most suitable", syn: "perfect", ant: "imperfect", ex: "This is the ___ location." },
  { word: "ignorant", meaning: "lacking knowledge", syn: "uninformed", ant: "knowledgeable", ex: "He was ___ of the rules." },
  { word: "immense", meaning: "extremely large or great", syn: "vast", ant: "tiny", ex: "The project required ___ effort." },
  { word: "impressive", meaning: "causing admiration", syn: "remarkable", ant: "unimpressive", ex: "Her performance was ___." },
  { word: "inferior", meaning: "lower in quality or rank", syn: "lesser", ant: "superior", ex: "This product is ___ to the original." },
  { word: "innocent", meaning: "not guilty", syn: "blameless", ant: "guilty", ex: "The jury found him ___." },
  { word: "intense", meaning: "very strong or extreme", syn: "extreme", ant: "mild", ex: "The heat was ___ today." },
  { word: "keen", meaning: "very eager or enthusiastic", syn: "eager", ant: "apathetic", ex: "She is ___ to learn new skills." },
  { word: "legitimate", meaning: "lawful or valid", syn: "valid", ant: "illegitimate", ex: "Is this a ___ business?" },
  { word: "loyal", meaning: "giving firm support", syn: "faithful", ant: "disloyal", ex: "He is a ___ friend." },
  { word: "magnificent", meaning: "extremely beautiful or impressive", syn: "splendid", ant: "ordinary", ex: "The palace is ___." },
  { word: "mature", meaning: "fully grown or developed", syn: "adult", ant: "immature", ex: "He is very ___ for his age." },
  { word: "modest", meaning: "not boastful about achievements", syn: "humble", ant: "boastful", ex: "She is ___ about her success." },
  { word: "mutual", meaning: "shared by two or more", syn: "shared", ant: "one-sided", ex: "It was a ___ agreement." },
  { word: "narrow", meaning: "small in width", syn: "thin", ant: "wide", ex: "The road became very ___." },
  { word: "neglect", meaning: "to fail to care for", syn: "ignore", ant: "attend", ex: "Don't ___ your health." },
  { word: "neutral", meaning: "not supporting either side", syn: "impartial", ant: "biased", ex: "The judge must remain ___." },
  { word: "noble", meaning: "having high moral qualities", syn: "honorable", ant: "ignoble", ex: "It was a ___ cause." },
  { word: "numerous", meaning: "many", syn: "many", ant: "few", ex: "There were ___ complaints." },
  { word: "obvious", meaning: "easily perceived or understood", syn: "clear", ant: "obscure", ex: "The answer is ___." },
  { word: "odd", meaning: "strange or unusual", syn: "strange", ant: "normal", ex: "That's an ___ coincidence." },
  { word: "optimistic", meaning: "hopeful about the future", syn: "hopeful", ant: "pessimistic", ex: "She remains ___ about the outcome." },
  { word: "ordinary", meaning: "normal, not special", syn: "common", ant: "extraordinary", ex: "It was just an ___ day." },
  { word: "overwhelm", meaning: "to have a strong emotional effect", syn: "overpower", ant: "underwhelm", ex: "The task can ___ beginners." },
  { word: "partial", meaning: "not complete", syn: "incomplete", ant: "complete", ex: "We only have ___ information." },
  { word: "passive", meaning: "accepting without resistance", syn: "submissive", ant: "active", ex: "He takes a ___ approach." },
  { word: "patient", meaning: "able to wait without anger", syn: "tolerant", ant: "impatient", ex: "Please be ___ while we check." },
  { word: "peculiar", meaning: "strange or unusual", syn: "weird", ant: "ordinary", ex: "There was a ___ smell in the room." },
  { word: "permanent", meaning: "lasting forever", syn: "lasting", ant: "temporary", ex: "She got a ___ job." },
  { word: "persuade", meaning: "to convince someone", syn: "convince", ant: "discourage", ex: "He tried to ___ her to join." },
  { word: "pleasant", meaning: "giving a sense of enjoyment", syn: "enjoyable", ant: "unpleasant", ex: "We had a ___ evening." },
  { word: "polite", meaning: "showing good manners", syn: "courteous", ant: "rude", ex: "Always be ___ to strangers." },
  { word: "possess", meaning: "to have or own", syn: "own", ant: "lack", ex: "She ___ great talent." },
  { word: "precise", meaning: "exact and accurate", syn: "exact", ant: "vague", ex: "Give me the ___ location." },
  { word: "preserve", meaning: "to keep in original state", syn: "maintain", ant: "destroy", ex: "We must ___ the forest." },
  { word: "previous", meaning: "existing before in time", syn: "former", ant: "next", ex: "My ___ job was in marketing." },
  { word: "primary", meaning: "most important or main", syn: "main", ant: "secondary", ex: "Safety is our ___ concern." },
  { word: "profound", meaning: "very great or deep", syn: "deep", ant: "shallow", ex: "The book had a ___ impact." },
  { word: "prominent", meaning: "important or well-known", syn: "notable", ant: "obscure", ex: "She is a ___ scientist." },
  { word: "prompt", meaning: "done without delay", syn: "quick", ant: "delayed", ex: "Thank you for your ___ reply." },
  { word: "proper", meaning: "correct or suitable", syn: "appropriate", ant: "improper", ex: "Use the ___ tool for the job." },
  { word: "prosperous", meaning: "successful and wealthy", syn: "thriving", ant: "struggling", ex: "The city became very ___." },
  { word: "pursue", meaning: "to follow or chase", syn: "chase", ant: "abandon", ex: "She decided to ___ a career in law." },
  { word: "rare", meaning: "not found or happening often", syn: "uncommon", ant: "common", ex: "Snow is ___ in this region." },
  { word: "rational", meaning: "based on reason", syn: "logical", ant: "irrational", ex: "Let's make a ___ decision." },
  { word: "refuse", meaning: "to say no to something", syn: "decline", ant: "accept", ex: "He ___ to answer the question." },
  { word: "relevant", meaning: "closely connected to the topic", syn: "pertinent", ant: "irrelevant", ex: "Only include ___ information." },
  { word: "reliable", meaning: "consistently good and trustworthy", syn: "dependable", ant: "unreliable", ex: "She is a ___ employee." },
  { word: "reluctant", meaning: "unwilling to do something", syn: "hesitant", ant: "eager", ex: "He was ___ to leave." },
  { word: "remarkable", meaning: "worthy of attention", syn: "extraordinary", ant: "ordinary", ex: "She made ___ progress." },
  { word: "remote", meaning: "far away from main centers", syn: "distant", ant: "nearby", ex: "They live in a ___ village." },
  { word: "represent", meaning: "to act or speak for", syn: "symbolize", ant: "misrepresent", ex: "The logo ___ our brand." },
  { word: "require", meaning: "to need something", syn: "need", ant: "have", ex: "This job ___ experience." },
  { word: "resemble", meaning: "to look like", syn: "mirror", ant: "differ", ex: "She ___ her mother." },
  { word: "resist", meaning: "to fight against", syn: "oppose", ant: "submit", ex: "They ___ the changes." },
  { word: "resolve", meaning: "to find a solution", syn: "solve", ant: "complicate", ex: "We need to ___ this issue." },
  { word: "restore", meaning: "to bring back to original state", syn: "repair", ant: "damage", ex: "They ___ the old painting." },
  { word: "reveal", meaning: "to make known", syn: "disclose", ant: "conceal", ex: "The report ___ the truth." },
  { word: "rigid", meaning: "stiff and not flexible", syn: "stiff", ant: "flexible", ex: "The rules are very ___." },
  { word: "rough", meaning: "not smooth or gentle", syn: "coarse", ant: "smooth", ex: "The surface felt ___." },
  { word: "satisfy", meaning: "to meet needs or expectations", syn: "please", ant: "disappoint", ex: "This answer doesn't ___ me." },
  { word: "scatter", meaning: "to spread in different directions", syn: "disperse", ant: "gather", ex: "The wind ___ the leaves." },
  { word: "secure", meaning: "safe and protected", syn: "safe", ant: "insecure", ex: "Make sure your password is ___." },
  { word: "sensitive", meaning: "quick to detect or respond", syn: "responsive", ant: "insensitive", ex: "He is ___ to criticism." },
  { word: "severe", meaning: "very serious or harsh", syn: "harsh", ant: "mild", ex: "The storm caused ___ damage." },
  { word: "shallow", meaning: "not deep", syn: "superficial", ant: "deep", ex: "The pool is too ___." },
  { word: "shrink", meaning: "to become smaller", syn: "contract", ant: "expand", ex: "Clothes ___ in hot water." },
  { word: "significant", meaning: "important or large enough to notice", syn: "major", ant: "insignificant", ex: "There was a ___ improvement." },
  { word: "sincere", meaning: "genuine and honest", syn: "genuine", ant: "insincere", ex: "Her apology was ___." },
  { word: "slight", meaning: "small in amount", syn: "minor", ant: "major", ex: "There was a ___ delay." },
  { word: "solid", meaning: "firm and hard", syn: "firm", ant: "liquid", ex: "The foundation is ___." },
  { word: "solve", meaning: "to find a solution to", syn: "resolve", ant: "complicate", ex: "Can you ___ this puzzle?" },
  { word: "specific", meaning: "clearly defined", syn: "particular", ant: "general", ex: "Give me ___ instructions." },
  { word: "stable", meaning: "not likely to change", syn: "steady", ant: "unstable", ex: "The economy is ___." },
  { word: "steep", meaning: "rising sharply", syn: "sharp", ant: "gradual", ex: "The hill was very ___." },
  { word: "strengthen", meaning: "to make stronger", syn: "fortify", ant: "weaken", ex: "Exercise can ___ your body." },
  { word: "strict", meaning: "demanding obedience", syn: "stern", ant: "lenient", ex: "The teacher is very ___." },
  { word: "struggle", meaning: "to make a great effort", syn: "strive", ant: "surrender", ex: "They ___ to survive." },
  { word: "subtle", meaning: "difficult to notice", syn: "delicate", ant: "obvious", ex: "There was a ___ difference." },
  { word: "sufficient", meaning: "enough for a purpose", syn: "adequate", ant: "insufficient", ex: "Do we have ___ resources?" },
  { word: "superior", meaning: "higher in quality", syn: "better", ant: "inferior", ex: "This brand is ___ to others." },
  { word: "surpass", meaning: "to exceed or be better than", syn: "exceed", ant: "fall behind", ex: "Sales ___ expectations." },
  { word: "suspect", meaning: "to believe something is true", syn: "guess", ant: "trust", ex: "I ___ he is lying." },
  { word: "sustain", meaning: "to maintain over time", syn: "maintain", ant: "discontinue", ex: "We must ___ economic growth." },
  { word: "swift", meaning: "happening quickly", syn: "fast", ant: "slow", ex: "The response was ___." },
  { word: "tense", meaning: "feeling worried and nervous", syn: "strained", ant: "relaxed", ex: "The atmosphere was ___." },
  { word: "thorough", meaning: "complete and careful", syn: "comprehensive", ant: "superficial", ex: "She did a ___ inspection." },
  { word: "tolerate", meaning: "to allow without opposing", syn: "endure", ant: "forbid", ex: "I can't ___ rudeness." },
  { word: "tremendous", meaning: "very great in size or degree", syn: "enormous", ant: "tiny", ex: "The project was a ___ success." },
  { word: "ultimate", meaning: "final or most important", syn: "final", ant: "initial", ex: "Safety is the ___ priority." },
  { word: "undergo", meaning: "to experience something", syn: "experience", ant: "avoid", ex: "He will ___ surgery tomorrow." },
  { word: "unique", meaning: "being the only one of its kind", syn: "distinctive", ant: "common", ex: "Every snowflake is ___." },
  { word: "urgent", meaning: "requiring immediate action", syn: "pressing", ant: "trivial", ex: "This is an ___ matter." },
  { word: "vague", meaning: "not clear or definite", syn: "unclear", ant: "precise", ex: "The instructions were ___." },
  { word: "valid", meaning: "legally or logically acceptable", syn: "legitimate", ant: "invalid", ex: "Is your passport still ___?" },
  { word: "vast", meaning: "very great in area or size", syn: "immense", ant: "small", ex: "The desert is ___." },
  { word: "vital", meaning: "absolutely necessary", syn: "essential", ant: "unnecessary", ex: "Sleep is ___ for health." },
  { word: "vivid", meaning: "producing strong clear images", syn: "bright", ant: "dull", ex: "She has ___ memories of childhood." },
  { word: "voluntary", meaning: "done by choice", syn: "optional", ant: "compulsory", ex: "Participation is ___." },
  { word: "vulnerable", meaning: "exposed to harm", syn: "exposed", ant: "protected", ex: "Children are ___ to illness." },
  { word: "wander", meaning: "to walk without purpose", syn: "roam", ant: "stay", ex: "We ___ through the old city." },
  { word: "warn", meaning: "to tell someone of danger", syn: "alert", ant: "reassure", ex: "I must ___ you about the risks." },
  { word: "weaken", meaning: "to make less strong", syn: "diminish", ant: "strengthen", ex: "The disease can ___ the body." },
  { word: "wealthy", meaning: "having a lot of money", syn: "rich", ant: "poor", ex: "He became ___ through hard work." },
  { word: "widespread", meaning: "found over a large area", syn: "prevalent", ant: "limited", ex: "The disease became ___." },
  { word: "willing", meaning: "ready and eager to do", syn: "ready", ant: "unwilling", ex: "She is ___ to help." },
  { word: "withdraw", meaning: "to take away or pull out", syn: "remove", ant: "deposit", ex: "I need to ___ money from the ATM." },
  { word: "yield", meaning: "to produce or give way", syn: "produce", ant: "resist", ex: "The farm ___ good crops this year." },
  { word: "abolish", meaning: "to officially end a law or system", syn: "eliminate", ant: "establish", ex: "They voted to ___ the old law." },
  { word: "absorb", meaning: "to take in or soak up", syn: "soak", ant: "emit", ex: "Sponges ___ water quickly." },
  { word: "abstract", meaning: "existing in thought, not physical", syn: "theoretical", ant: "concrete", ex: "Love is an ___ concept." },
  { word: "accelerate", meaning: "to increase speed", syn: "speed up", ant: "decelerate", ex: "The car began to ___." },
  { word: "accumulate", meaning: "to gather over time", syn: "collect", ant: "disperse", ex: "Dust ___ on the shelves." },
  { word: "adequate", meaning: "good enough for a purpose", syn: "sufficient", ant: "inadequate", ex: "The response was ___." },
  { word: "advocate", meaning: "to support publicly", syn: "promote", ant: "oppose", ex: "She ___ for equal rights." },
  { word: "allocate", meaning: "to distribute for a purpose", syn: "assign", ant: "withhold", ex: "We need to ___ more funds." },
  { word: "ambiguous", meaning: "having more than one meaning", syn: "unclear", ant: "clear", ex: "The statement was ___." },
  { word: "anticipate", meaning: "to expect or predict", syn: "foresee", ant: "ignore", ex: "We ___ heavy traffic today." },
];

function shuffle(arr) {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}

function pick(arr, exclude, count) {
  const filtered = arr.filter(x => !exclude.includes(x));
  return shuffle(filtered).slice(0, count);
}

const allMeanings = wordBank.map(w => w.meaning);
const allSynonyms = wordBank.map(w => w.syn);
const allAntonyms = wordBank.map(w => w.ant);
const allWords = wordBank.map(w => w.word);

const questions = [];
let id = 1;

for (const w of wordBank) {
  // TYPE 1: What does "word" mean?
  const wrongMeanings = pick(allMeanings, [w.meaning], 3);
  const meaningOpts = shuffle([w.meaning, ...wrongMeanings]);
  questions.push({
    id: id++,
    type: "meaning",
    question: `What does "${w.word}" mean?`,
    options: meaningOpts,
    correct: meaningOpts.indexOf(w.meaning),
    difficulty: "medium"
  });

  // TYPE 2: Choose the synonym
  const wrongSyns = pick(allSynonyms, [w.syn], 3);
  const synOpts = shuffle([w.syn, ...wrongSyns]);
  questions.push({
    id: id++,
    type: "synonym",
    question: `Which word is closest in meaning to "${w.word}"?`,
    options: synOpts,
    correct: synOpts.indexOf(w.syn),
    difficulty: "medium"
  });

  // TYPE 3: Choose the antonym
  const wrongAnts = pick(allAntonyms, [w.ant], 3);
  const antOpts = shuffle([w.ant, ...wrongAnts]);
  questions.push({
    id: id++,
    type: "antonym",
    question: `What is the opposite of "${w.word}"?`,
    options: antOpts,
    correct: antOpts.indexOf(w.ant),
    difficulty: "medium"
  });

  // TYPE 4: Fill in the blank
  if (w.ex.includes("___")) {
    const wrongWords = pick(allWords, [w.word], 3);
    const fillOpts = shuffle([w.word, ...wrongWords]);
    questions.push({
      id: id++,
      type: "fill_blank",
      question: w.ex,
      options: fillOpts,
      correct: fillOpts.indexOf(w.word),
      difficulty: "hard"
    });
  }

  // TYPE 5: Which word matches this definition?
  const wrongDefWords = pick(allWords, [w.word], 3);
  const defOpts = shuffle([w.word, ...wrongDefWords]);
  questions.push({
    id: id++,
    type: "definition",
    question: `Which word means: "${w.meaning}"?`,
    options: defOpts,
    correct: defOpts.indexOf(w.word),
    difficulty: "hard"
  });
}

console.log(`Generated ${questions.length} quiz questions.`);

const outputPath = path.join(__dirname, '..', 'assets', 'data', 'quiz_questions.json');
fs.writeFileSync(outputPath, JSON.stringify(questions, null, 2), 'utf-8');
console.log(`Saved to: ${outputPath}`);
