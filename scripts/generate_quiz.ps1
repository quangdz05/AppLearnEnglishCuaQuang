$wordBank = @(
  @{w="abandon";m="to leave permanently";s="desert";a="keep";ex="They had to ___ their home during the storm."}
  @{w="achieve";m="to succeed in reaching a goal";s="accomplish";a="fail";ex="She worked hard to ___ her dream."}
  @{w="adapt";m="to change to suit new conditions";s="adjust";a="resist";ex="Animals ___ to their environment."}
  @{w="admit";m="to accept something is true";s="acknowledge";a="deny";ex="He had to ___ his mistake."}
  @{w="afford";m="to have enough money for";s="manage";a="lack";ex="I can't ___ a new car right now."}
  @{w="agree";m="to have the same opinion";s="concur";a="disagree";ex="We all ___ on the plan."}
  @{w="allow";m="to give permission";s="permit";a="forbid";ex="The teacher doesn't ___ phones in class."}
  @{w="announce";m="to make something known publicly";s="declare";a="conceal";ex="The company will ___ the results today."}
  @{w="appear";m="to come into sight";s="emerge";a="disappear";ex="Stars ___ in the night sky."}
  @{w="apply";m="to make a formal request";s="submit";a="withdraw";ex="I want to ___ for this scholarship."}
  @{w="approve";m="to accept or agree to";s="endorse";a="reject";ex="The board will ___ the budget."}
  @{w="argue";m="to give reasons for or against";s="debate";a="agree";ex="They always ___ about politics."}
  @{w="arrange";m="to put in order or plan";s="organize";a="disrupt";ex="Please ___ a meeting for Monday."}
  @{w="arrive";m="to reach a destination";s="reach";a="depart";ex="The train will ___ at 3 PM."}
  @{w="assist";m="to help someone";s="aid";a="hinder";ex="Can you ___ me with this task?"}
  @{w="assume";m="to accept as true without proof";s="presume";a="doubt";ex="Don't ___ you know the answer."}
  @{w="attach";m="to join or connect";s="fasten";a="detach";ex="Please ___ the file to your email."}
  @{w="attempt";m="to try to do something";s="try";a="abandon";ex="She will ___ the exam again."}
  @{w="attend";m="to be present at";s="participate";a="skip";ex="I need to ___ the conference."}
  @{w="attract";m="to draw interest or attention";s="appeal";a="repel";ex="Bright colors ___ butterflies."}
  @{w="avoid";m="to keep away from";s="evade";a="confront";ex="Try to ___ junk food."}
  @{w="bear";m="to tolerate or endure";s="endure";a="surrender";ex="I can't ___ the noise anymore."}
  @{w="behave";m="to act in a certain way";s="conduct";a="misbehave";ex="Please ___ politely in public."}
  @{w="believe";m="to accept as true";s="trust";a="doubt";ex="I ___ you can do it."}
  @{w="belong";m="to be the property of";s="own";a="disown";ex="This book doesn't ___ to me."}
  @{w="blame";m="to say someone is responsible";s="accuse";a="praise";ex="Don't ___ others for your mistakes."}
  @{w="borrow";m="to take temporarily";s="loan";a="lend";ex="Can I ___ your pen?"}
  @{w="breathe";m="to take air into the lungs";s="inhale";a="suffocate";ex="Just relax and ___ deeply."}
  @{w="broadcast";m="to send out a program on TV or radio";s="transmit";a="receive";ex="They ___ the news every evening."}
  @{w="build";m="to construct something";s="construct";a="demolish";ex="They plan to ___ a new school."}
  @{w="calculate";m="to determine by math";s="compute";a="estimate";ex="Please ___ the total cost."}
  @{w="capture";m="to catch or take by force";s="seize";a="release";ex="The police managed to ___ the thief."}
  @{w="celebrate";m="to mark a special occasion";s="commemorate";a="ignore";ex="We ___ birthdays with a cake."}
  @{w="challenge";m="to test someone's abilities";s="dare";a="support";ex="This project will ___ your skills."}
  @{w="claim";m="to state something is true";s="assert";a="deny";ex="He ___ to be an expert."}
  @{w="clarify";m="to make easier to understand";s="explain";a="confuse";ex="Can you ___ this paragraph?"}
  @{w="collapse";m="to fall down suddenly";s="crumble";a="stand";ex="The old building might ___."}
  @{w="combine";m="to join together";s="merge";a="separate";ex="Let's ___ our ideas."}
  @{w="commit";m="to pledge or carry out";s="dedicate";a="neglect";ex="You must ___ to the plan."}
  @{w="communicate";m="to share information";s="convey";a="withhold";ex="It's important to ___ clearly."}
  @{w="compare";m="to examine similarities";s="contrast";a="ignore";ex="Let's ___ the two products."}
  @{w="compete";m="to try to win against others";s="rival";a="cooperate";ex="Teams ___ for the championship."}
  @{w="complain";m="to express dissatisfaction";s="protest";a="praise";ex="Customers often ___ about delays."}
  @{w="concentrate";m="to focus attention";s="focus";a="distract";ex="I need to ___ on my work."}
  @{w="conclude";m="to bring to an end";s="finish";a="begin";ex="Let me ___ with a summary."}
  @{w="confuse";m="to make unclear or puzzled";s="bewilder";a="clarify";ex="The instructions ___ many people."}
  @{w="connect";m="to join or link together";s="link";a="disconnect";ex="This bridge ___ two islands."}
  @{w="consider";m="to think carefully about";s="ponder";a="ignore";ex="We should ___ all options."}
  @{w="consist";m="to be made up of";s="comprise";a="exclude";ex="The team ___ of five members."}
  @{w="consume";m="to eat, drink, or use up";s="devour";a="produce";ex="Humans ___ too much plastic."}
  @{w="contain";m="to hold inside";s="include";a="exclude";ex="This box ___ fragile items."}
  @{w="contribute";m="to give to a common purpose";s="donate";a="withhold";ex="Everyone should ___ to the project."}
  @{w="convince";m="to make someone believe";s="persuade";a="discourage";ex="She tried to ___ him to stay."}
  @{w="cooperate";m="to work together";s="collaborate";a="compete";ex="The two countries ___ on trade."}
  @{w="create";m="to make something new";s="produce";a="destroy";ex="Artists ___ beautiful works."}
  @{w="criticize";m="to express disapproval";s="judge";a="praise";ex="Don't ___ without offering solutions."}
  @{w="decrease";m="to make or become smaller";s="reduce";a="increase";ex="Sales ___ during the off-season."}
  @{w="defend";m="to protect from attack";s="protect";a="attack";ex="Soldiers ___ the border."}
  @{w="define";m="to state the exact meaning";s="describe";a="obscure";ex="How do you ___ success?"}
  @{w="delay";m="to make late or postpone";s="postpone";a="accelerate";ex="Rain might ___ the match."}
  @{w="accurate";m="correct and exact";s="precise";a="inaccurate";ex="The report must be ___."}
  @{w="adequate";m="enough or satisfactory";s="sufficient";a="inadequate";ex="The food supply is ___."}
  @{w="ambitious";m="having a strong desire to succeed";s="driven";a="lazy";ex="She is very ___ in her career."}
  @{w="ancient";m="very old";s="antique";a="modern";ex="They explored ___ ruins."}
  @{w="anxious";m="feeling worried or nervous";s="nervous";a="calm";ex="He felt ___ before the exam."}
  @{w="apparent";m="clearly visible or obvious";s="obvious";a="hidden";ex="The problem was ___ to everyone."}
  @{w="appropriate";m="suitable for the situation";s="fitting";a="inappropriate";ex="Wear ___ clothes for the interview."}
  @{w="aware";m="having knowledge of";s="conscious";a="unaware";ex="Are you ___ of the risks?"}
  @{w="beneficial";m="having a good effect";s="helpful";a="harmful";ex="Exercise is ___ for health."}
  @{w="bold";m="showing courage";s="brave";a="timid";ex="It was a ___ decision."}
  @{w="brief";m="lasting only a short time";s="short";a="lengthy";ex="Keep your speech ___."}
  @{w="brilliant";m="very bright or clever";s="outstanding";a="dull";ex="She has a ___ mind."}
  @{w="broad";m="wide in extent";s="wide";a="narrow";ex="The river is very ___."}
  @{w="capable";m="having the ability to do";s="competent";a="incapable";ex="She is ___ of leading the team."}
  @{w="cautious";m="careful to avoid danger";s="careful";a="reckless";ex="Be ___ when crossing the road."}
  @{w="certain";m="sure or definite";s="sure";a="uncertain";ex="I'm ___ about my decision."}
  @{w="complex";m="consisting of many parts";s="complicated";a="simple";ex="This is a ___ problem."}
  @{w="confident";m="feeling sure of oneself";s="assured";a="insecure";ex="She feels ___ about the test."}
  @{w="conscious";m="aware of one's surroundings";s="aware";a="unconscious";ex="He became ___ after surgery."}
  @{w="considerable";m="notably large or important";s="significant";a="negligible";ex="There was a ___ delay."}
  @{w="consistent";m="always the same";s="steady";a="inconsistent";ex="Quality must be ___."}
  @{w="content";m="satisfied and happy";s="satisfied";a="discontent";ex="She felt ___ with her life."}
  @{w="convenient";m="easy and suitable";s="handy";a="inconvenient";ex="The store is in a ___ location."}
  @{w="crucial";m="extremely important";s="vital";a="trivial";ex="This step is ___ for success."}
  @{w="curious";m="eager to learn or know";s="inquisitive";a="indifferent";ex="Children are naturally ___."}
  @{w="decent";m="of an acceptable standard";s="respectable";a="poor";ex="He earns a ___ salary."}
  @{w="deliberate";m="done on purpose";s="intentional";a="accidental";ex="It was a ___ act."}
  @{w="desperate";m="feeling hopeless";s="hopeless";a="hopeful";ex="The situation was ___."}
  @{w="distinct";m="clearly different";s="unique";a="similar";ex="Each culture has ___ traditions."}
  @{w="dominant";m="most important or powerful";s="leading";a="minor";ex="English is the ___ language in business."}
  @{w="eager";m="wanting very much to do";s="enthusiastic";a="reluctant";ex="She was ___ to start the job."}
  @{w="efficient";m="working well without waste";s="productive";a="wasteful";ex="This engine is very ___."}
  @{w="elegant";m="graceful and stylish";s="graceful";a="clumsy";ex="She wore an ___ dress."}
  @{w="enormous";m="very large in size";s="huge";a="tiny";ex="The whale is an ___ creature."}
  @{w="essential";m="absolutely necessary";s="vital";a="optional";ex="Water is ___ for life."}
  @{w="evident";m="clearly seen or understood";s="obvious";a="unclear";ex="His improvement was ___."}
  @{w="excessive";m="more than necessary";s="extreme";a="moderate";ex="___ sugar is bad for health."}
  @{w="familiar";m="well known from experience";s="known";a="unfamiliar";ex="The face looked ___ to me."}
  @{w="fierce";m="showing strong aggression";s="intense";a="gentle";ex="The competition was ___."}
  @{w="flexible";m="able to bend or change easily";s="adaptable";a="rigid";ex="We need a ___ schedule."}
  @{w="fortunate";m="having good luck";s="lucky";a="unfortunate";ex="She was ___ to survive."}
  @{w="fragile";m="easily broken";s="delicate";a="sturdy";ex="Handle the ___ items carefully."}
  @{w="frequent";m="happening often";s="regular";a="rare";ex="She makes ___ visits to the library."}
  @{w="generous";m="willing to give more";s="charitable";a="selfish";ex="He is ___ with his time."}
  @{w="genuine";m="truly what it seems to be";s="authentic";a="fake";ex="This is a ___ leather bag."}
  @{w="gradual";m="happening slowly over time";s="steady";a="sudden";ex="There was a ___ improvement."}
  @{w="grateful";m="feeling thankful";s="thankful";a="ungrateful";ex="I am ___ for your help."}
  @{w="harsh";m="severe or cruel";s="severe";a="mild";ex="The winter was very ___."}
  @{w="hesitant";m="unsure or slow to act";s="reluctant";a="decisive";ex="She was ___ to speak up."}
  @{w="honest";m="telling the truth";s="truthful";a="dishonest";ex="He gave an ___ answer."}
  @{w="hostile";m="unfriendly or aggressive";s="aggressive";a="friendly";ex="The crowd turned ___."}
  @{w="humble";m="not proud or arrogant";s="modest";a="arrogant";ex="He remained ___ despite fame."}
  @{w="ideal";m="perfect or most suitable";s="perfect";a="imperfect";ex="This is the ___ location."}
  @{w="ignorant";m="lacking knowledge";s="uninformed";a="knowledgeable";ex="He was ___ of the rules."}
  @{w="immense";m="extremely large or great";s="vast";a="tiny";ex="The project required ___ effort."}
  @{w="impressive";m="causing admiration";s="remarkable";a="unimpressive";ex="Her performance was ___."}
  @{w="inferior";m="lower in quality or rank";s="lesser";a="superior";ex="This product is ___ to the original."}
  @{w="innocent";m="not guilty";s="blameless";a="guilty";ex="The jury found him ___."}
  @{w="intense";m="very strong or extreme";s="extreme";a="mild";ex="The heat was ___ today."}
  @{w="keen";m="very eager or enthusiastic";s="eager";a="apathetic";ex="She is ___ to learn new skills."}
  @{w="legitimate";m="lawful or valid";s="valid";a="illegitimate";ex="Is this a ___ business?"}
  @{w="loyal";m="giving firm support";s="faithful";a="disloyal";ex="He is a ___ friend."}
  @{w="magnificent";m="extremely beautiful or impressive";s="splendid";a="ordinary";ex="The palace is ___."}
  @{w="mature";m="fully grown or developed";s="adult";a="immature";ex="He is very ___ for his age."}
  @{w="modest";m="not boastful about achievements";s="humble";a="boastful";ex="She is ___ about her success."}
  @{w="mutual";m="shared by two or more";s="shared";a="one-sided";ex="It was a ___ agreement."}
  @{w="narrow";m="small in width";s="thin";a="wide";ex="The road became very ___."}
  @{w="neutral";m="not supporting either side";s="impartial";a="biased";ex="The judge must remain ___."}
  @{w="noble";m="having high moral qualities";s="honorable";a="ignoble";ex="It was a ___ cause."}
  @{w="numerous";m="many in number";s="many";a="few";ex="There were ___ complaints."}
  @{w="obvious";m="easily perceived or understood";s="clear";a="obscure";ex="The answer is ___."}
  @{w="odd";m="strange or unusual";s="strange";a="normal";ex="That's an ___ coincidence."}
  @{w="optimistic";m="hopeful about the future";s="hopeful";a="pessimistic";ex="She remains ___ about the outcome."}
  @{w="ordinary";m="normal, not special";s="common";a="extraordinary";ex="It was just an ___ day."}
  @{w="partial";m="not complete";s="incomplete";a="complete";ex="We only have ___ information."}
  @{w="passive";m="accepting without resistance";s="submissive";a="active";ex="He takes a ___ approach."}
  @{w="patient";m="able to wait without anger";s="tolerant";a="impatient";ex="Please be ___ while we check."}
  @{w="peculiar";m="strange or unusual";s="weird";a="ordinary";ex="There was a ___ smell in the room."}
  @{w="permanent";m="lasting forever";s="lasting";a="temporary";ex="She got a ___ job."}
  @{w="pleasant";m="giving a sense of enjoyment";s="enjoyable";a="unpleasant";ex="We had a ___ evening."}
  @{w="polite";m="showing good manners";s="courteous";a="rude";ex="Always be ___ to strangers."}
  @{w="precise";m="exact and accurate";s="exact";a="vague";ex="Give me the ___ location."}
  @{w="previous";m="existing before in time";s="former";a="next";ex="My ___ job was in marketing."}
  @{w="primary";m="most important or main";s="main";a="secondary";ex="Safety is our ___ concern."}
  @{w="profound";m="very great or deep";s="deep";a="shallow";ex="The book had a ___ impact."}
  @{w="prominent";m="important or well-known";s="notable";a="obscure";ex="She is a ___ scientist."}
  @{w="prompt";m="done without delay";s="quick";a="delayed";ex="Thank you for your ___ reply."}
  @{w="proper";m="correct or suitable";s="appropriate";a="improper";ex="Use the ___ tool for the job."}
  @{w="prosperous";m="successful and wealthy";s="thriving";a="struggling";ex="The city became very ___."}
  @{w="rare";m="not found or happening often";s="uncommon";a="common";ex="Snow is ___ in this region."}
  @{w="rational";m="based on reason";s="logical";a="irrational";ex="Let's make a ___ decision."}
  @{w="relevant";m="closely connected to the topic";s="pertinent";a="irrelevant";ex="Only include ___ information."}
  @{w="reliable";m="consistently good and trustworthy";s="dependable";a="unreliable";ex="She is a ___ employee."}
  @{w="reluctant";m="unwilling to do something";s="hesitant";a="eager";ex="He was ___ to leave."}
  @{w="remarkable";m="worthy of attention";s="extraordinary";a="ordinary";ex="She made ___ progress."}
  @{w="remote";m="far away from main centers";s="distant";a="nearby";ex="They live in a ___ village."}
  @{w="rigid";m="stiff and not flexible";s="stiff";a="flexible";ex="The rules are very ___."}
  @{w="rough";m="not smooth or gentle";s="coarse";a="smooth";ex="The surface felt ___."}
  @{w="secure";m="safe and protected";s="safe";a="insecure";ex="Make sure your password is ___."}
  @{w="sensitive";m="quick to detect or respond";s="responsive";a="insensitive";ex="He is ___ to criticism."}
  @{w="severe";m="very serious or harsh";s="harsh";a="mild";ex="The storm caused ___ damage."}
  @{w="shallow";m="not deep";s="superficial";a="deep";ex="The pool is too ___."}
  @{w="significant";m="important enough to notice";s="major";a="insignificant";ex="There was a ___ improvement."}
  @{w="sincere";m="genuine and honest";s="genuine";a="insincere";ex="Her apology was ___."}
  @{w="slight";m="small in amount";s="minor";a="major";ex="There was a ___ delay."}
  @{w="solid";m="firm and hard";s="firm";a="fragile";ex="The foundation is ___."}
  @{w="specific";m="clearly defined";s="particular";a="general";ex="Give me ___ instructions."}
  @{w="stable";m="not likely to change";s="steady";a="unstable";ex="The economy is ___."}
  @{w="steep";m="rising sharply";s="sharp";a="gradual";ex="The hill was very ___."}
  @{w="strict";m="demanding obedience";s="stern";a="lenient";ex="The teacher is very ___."}
  @{w="subtle";m="difficult to notice";s="delicate";a="obvious";ex="There was a ___ difference."}
  @{w="sufficient";m="enough for a purpose";s="adequate";a="insufficient";ex="Do we have ___ resources?"}
  @{w="superior";m="higher in quality";s="better";a="inferior";ex="This brand is ___ to others."}
  @{w="swift";m="happening quickly";s="fast";a="slow";ex="The response was ___."}
  @{w="tense";m="feeling worried and nervous";s="strained";a="relaxed";ex="The atmosphere was ___."}
  @{w="thorough";m="complete and careful";s="comprehensive";a="superficial";ex="She did a ___ inspection."}
  @{w="tremendous";m="very great in size or degree";s="enormous";a="tiny";ex="The project was a ___ success."}
  @{w="ultimate";m="final or most important";s="final";a="initial";ex="Safety is the ___ priority."}
  @{w="unique";m="being the only one of its kind";s="distinctive";a="common";ex="Every snowflake is ___."}
  @{w="urgent";m="requiring immediate action";s="pressing";a="trivial";ex="This is an ___ matter."}
  @{w="vague";m="not clear or definite";s="unclear";a="precise";ex="The instructions were ___."}
  @{w="valid";m="legally or logically acceptable";s="legitimate";a="invalid";ex="Is your passport still ___?"}
  @{w="vast";m="very great in area or size";s="immense";a="small";ex="The desert is ___."}
  @{w="vital";m="absolutely necessary";s="essential";a="unnecessary";ex="Sleep is ___ for health."}
  @{w="vivid";m="producing strong clear images";s="bright";a="dull";ex="She has ___ memories of childhood."}
  @{w="voluntary";m="done by choice";s="optional";a="compulsory";ex="Participation is ___."}
  @{w="vulnerable";m="exposed to harm";s="exposed";a="protected";ex="Children are ___ to illness."}
  @{w="wealthy";m="having a lot of money";s="rich";a="poor";ex="He became ___ through hard work."}
  @{w="widespread";m="found over a large area";s="prevalent";a="limited";ex="The disease became ___."}
  @{w="willing";m="ready and eager to do";s="ready";a="unwilling";ex="She is ___ to help."}
  @{w="abstract";m="existing in thought, not physical";s="theoretical";a="concrete";ex="Love is an ___ concept."}
  @{w="ambiguous";m="having more than one meaning";s="unclear";a="clear";ex="The statement was ___."}
)

function Shuffle($arr) {
  $a = @($arr | Get-Random -Count $arr.Count)
  return $a
}

function PickDistractors($all, $exclude, $count) {
  $filtered = @($all | Where-Object { $_ -ne $exclude })
  $picked = @($filtered | Get-Random -Count ([Math]::Min($count, $filtered.Count)))
  return $picked
}

$allMeanings = @($wordBank | ForEach-Object { $_.m })
$allSynonyms = @($wordBank | ForEach-Object { $_.s })
$allAntonyms = @($wordBank | ForEach-Object { $_.a })
$allWords    = @($wordBank | ForEach-Object { $_.w })

$questions = [System.Collections.ArrayList]::new()
$id = 1

foreach ($w in $wordBank) {
  # TYPE 1: meaning
  $wrong = PickDistractors $allMeanings $w.m 3
  $opts = Shuffle (@($w.m) + $wrong)
  $correct = [array]::IndexOf($opts, $w.m)
  [void]$questions.Add([ordered]@{id=$id;type="meaning";question="What does `"$($w.w)`" mean?";options=$opts;correct=$correct;difficulty="medium"})
  $id++

  # TYPE 2: synonym
  $wrong = PickDistractors $allSynonyms $w.s 3
  $opts = Shuffle (@($w.s) + $wrong)
  $correct = [array]::IndexOf($opts, $w.s)
  [void]$questions.Add([ordered]@{id=$id;type="synonym";question="Which word is closest in meaning to `"$($w.w)`"?";options=$opts;correct=$correct;difficulty="medium"})
  $id++

  # TYPE 3: antonym
  $wrong = PickDistractors $allAntonyms $w.a 3
  $opts = Shuffle (@($w.a) + $wrong)
  $correct = [array]::IndexOf($opts, $w.a)
  [void]$questions.Add([ordered]@{id=$id;type="antonym";question="What is the opposite of `"$($w.w)`"?";options=$opts;correct=$correct;difficulty="medium"})
  $id++

  # TYPE 4: fill blank
  if ($w.ex -match "___") {
    $wrong = PickDistractors $allWords $w.w 3
    $opts = Shuffle (@($w.w) + $wrong)
    $correct = [array]::IndexOf($opts, $w.w)
    [void]$questions.Add([ordered]@{id=$id;type="fill_blank";question="Fill in the blank: $($w.ex)";options=$opts;correct=$correct;difficulty="hard"})
    $id++
  }

  # TYPE 5: definition match
  $wrong = PickDistractors $allWords $w.w 3
  $opts = Shuffle (@($w.w) + $wrong)
  $correct = [array]::IndexOf($opts, $w.w)
  [void]$questions.Add([ordered]@{id=$id;type="definition";question="Which word means: `"$($w.m)`"?";options=$opts;correct=$correct;difficulty="hard"})
  $id++
}

$json = $questions | ConvertTo-Json -Depth 5
$outputPath = "d:\AndroidProjects\FlashCardEng\assets\data\quiz_questions.json"
[System.IO.File]::WriteAllText($outputPath, $json, [System.Text.Encoding]::UTF8)
Write-Host "Generated $($questions.Count) quiz questions."
Write-Host "Saved to: $outputPath"
