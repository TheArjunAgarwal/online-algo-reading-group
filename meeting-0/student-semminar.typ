#import "@preview/typslides:1.3.4": *
#import "@preview/deckz:0.3.1"

// Project configuration
#show: typslides.with(
  ratio: "16-9",
  theme: "bluey",
  font: "Fira Sans",
  font-size: 20pt,
  link-style: "color",
  show-progress: true,
)

// The front slide is the first slide of your presentation
#front-slide(
  title: "Fighting Uncertainty with Randomness",
  subtitle: [An Introduction to Online Algorithms],
  authors: "Arjun Agarwal, BSc III",
  info: [CMI Student Seminars Fall 2026],
)

#table-of-contents()

#title-slide("Introduction")

#slide(title: "Ice Skating Problem")[
Let's say a person wants to take some ice skating lessons. 
- They could take an individual class for \$1,
- a three month membership for \$40
- a six month membership for \$60,
- an year long membership for \$75. 

Every month has say 20 classes.

So what do we do?
]

#slide(title: "What are algorithms?")[
Two undeniably true things about the human experience:
+ We are absolutely surrounded by problems
+ Our time and resources are far too limited to spend forever solving them

*This is the entire motivation for the study of algorithms.*

Long before computers existed, people developed algorithms, *literally a series of steps to solve a problem*, for arithmetic, navigation, voting, logistics and trade among variety of topics.

Computers simply gave us the ability to apply those ideas at otherwise impossible
scales.
]

#slide(title : "Online Algorithms")[
While in the classical setting, an algorithm is given all the information upfront. For example: 
  - a route finding algorithm usually takes the whole map as the input before computing the shortest route.
  -  a voting algorithm takes all the votes as input before telling us the winner(s).
  -  a packing algorithm takes the size of goods and space in ships as input before giving us an optimal packing scheme.

But in many real-world settings, we have to make decisions under uncertainty.

This uncertainty might stem from incomplete information, changing environments or unpredictable events.

This subfield of algorithms, named *Online Algorithms* is what we will talk about today. 
]

#title-slide("Ski-Rental Problem")
#slide(title: "A Simpler Problem")[
  Let's talk about a slightly simpler problem.
  #framed(title: "Ski-Rental Problem")[
  A person is planning to try skiing out. They can rent skis out for \$1 and buy a pair for \$B.
  ]

  We will use $B = 10$ as a running example.
]

#slide(title: "'Prophet' Method")[
  Let's say the person is very self-aware and knows exactly how many times they will go skiing. If that number is less than 10, they are better off renting and if it is greater, they are better off buying. Easy!

  However, most of us don't really posses the ability to look deep inside our souls and find the answers to 'how many times will I ski?'. Hence, the above method is not very practical and is often called 'the Prophet method'.
]

#slide(title: "Naive Method")[
  A slightly more practical but naive method is to buy a pair the 10th time you go to Ski. If you get bored before the 10th ski, you spent as little as possible. On the other hand, if you end up skiing more than 10 times, you spent \$19 over a 'Prophet' spending \$10. That is almost twice as much. Could we do better?

  Making the purchase at a different day $alpha in [0,10]$ doesn't seem to work any better as well as if we end up skating $alpha$ days, we have overpaid by a ratio of $
  
  (10 + alpha - 1)/(alpha) = 9/alpha + 1 <= 1.9
  $

  And for a general $B$, the competitive ratio goes to $2$.
]
#slide(title: [Flipping #strike[the table] some coins])[
  We created a bad bound for our algorithm by choosing a specific value of the number of days. While we can't stop the universe from being mean, we can be a little random and make it harder for us to be caged into a worst case.

  Consider this scheme: On the 8th ski trip, you flip a coin. If it turns up heads, you buy skis now otherwise you buy it on the 10th trip. This performs better on average.

  - If you call it quits before the 8th trip, it's the same as 'Prophet'. 
  - If you quit after the 8th trip, you spend $(8 + (10 + 7))/2 = 12.5$ in comparison to the Prophet's $8$ for a ratio of $1.56$. 
  - If you quit after the 9th trip, you spend $(9 + 17)/2 = 13$ in comparison to a Prophet's $9$ for a ratio of $1.44$. 
  - If you make more than 10 trips, you spend $(19 + 17)/2 = 18$ in comparison to a Prophet's $10$ for a ratio of $1.8$.
]

#slide(title: [Flipping #strike[the table] some coins])[
  Thus, even in the worst case, this is better than our break-even strategy. The worst possible ratio against the prophet is called the 'Competitive Ratio'. In this case, it was $1.8$.

Can we do better?

As it turns out, yes. Instead of flipping an even coin on visit 8, let's flip a special coin that turn's up head 2/3 times and tails 1/3 times. This will give a ratio of about $1.76$.

Actually, there is nothing special about visit 8 and visit 10. We could roll a special 10 sided dice and buy on the day that turns up on the dice. The dice is surely not even, as we should be much more likely to buy on the 10th visit than on the 1st.

An equivalent form is that we have a random variable $A$ with support on $[1,10]$ that we observe before the first visit and buy after those many visits.

So how do we choose the probabilities of $A$ taking these values? 
]

#slide(title: "Towards a solution")[
  Assume that the universe hates you and suppose our strategy has the worst expected performance if you stop ski-ing on day 6. In that case, universe would always make us stop ski-ing at day 6. 
  
  But then you can modify the probabilities of our dice with that information, but so can the universe (by moving to some other day) and so can you and so on... 
  
  This would mean, the universe really doesn't have a preference on which day to make you stop skiing. That is, the expected ratio is same for each of the 10 days (note, the algorithms performance doesn't change post the 10th day as the 'prophet' spends \$10 while our expected spend is also same as day 10).
]

#slide(title: "A Set of Linear Equations")[
Let's assume the ratio to be $r$. We can now make a linear equation in 10 variables
$
10 p_1 + p_2 + p_3 + dots + p_(10) &= r\
10 p_1 + 11 p_2 + 2 p_3 + dots + 2 p_(10) &= 2r\
10 p_1 + 11 p_2 + 12 p_3 + dots + 3 p_(10) &= 3r\
&dots.v\
10 p_1 + 11 p_2 + 12 p_3 + dots + 19 p_(10) &= 10r
$
with $p_i = PP(A = i)$. We also need to enforce $p_1 + p_2 + dots + p_(10) = 1$ and $0 <= p_i <= 1$ for all $i$.
]

#slide(title: "Solving the Equations")[
With these, the only feasible solution is found at $r = 1/(1 - (1 - 1/10)^10) approx 1.53533993279$ with $p_i = r/10 (11/10)^(i-1)$.

As the number of days and cost increase, this bound converges to $r = 3/(e-1) approx 1.58197670687$ and $p_i = r/n (1 + 1/n)^(i+1)$ for $1 <= i <= n$ as $n -> oo$.

That means, even if the universe hates us, on the long run, we don't overpay by more than 60 cents on the dollar. But could we do better?
]

#title-slide("Yao's Principle")

#slide(title: "Yao's Principle")[
In randomized algorithms, a common tool used to prove optimality is something called Yao's Principle:

#framed(title: "Yao's Principle")[
For a given problem where the 'cost' for input instance $x$ and algorithm $a$ is $c(x, a)$, $cal(X)$ is a distribution over the space of algorithms and $cal(A)$ is a distribution over the algorithms to solve the problem:
$
max_(x in cal(X)) EE(c(x, cal(A))) >= min_(a in cal(A)) EE(c(cal(X), a))
$
]

The left-hand side of the inequality is what will will try to lower-bound: It is the worst-case performance of randomized algorithm $cal(A)$. The right-hand side will be easier to talk about, because algorithms there are deterministic.

The proof is pretty much just moving of summations.
]

#slide(title: "Optimality for Ski-Rental Problem")[
For the Ski-Rental Problem, note that any deterministic algorithm can be characterized by the day $a$ on which it buys.

If $cal(X) <= a$, we incur cost $cal(X)$ while we incur the cost $a + B$ otherwise.

This makes $min_(a in cal(A)) bb(E)(c(cal(X), a)) = min_(a in cal(A)) bb(E)(cal(X) | cal(X) <= a) bb(P)(cal(X) <= a) +(a + B) bb(P)(cal(X) > a)$


Let $S_(i) = bb(P)(cal(X) >= i))$.

 Thus, we can rewrite as: $min_(a in cal(A))bb(E)(c(cal(X), a)) = sum_(i = 1)^(a) S_(i) + B S_(a + 1)$.

 We would like to choose a distribution such that the choice of $a$ doesn't matter as if it did, we could choose a different $cal(X)$ for a worse bond.

 As $bb(E)(c(cal(X), a+1)) = bb(E)(c(cal(X), a)) => S_(a + 1) =(1 - 1/B) S_(a)$

 We can use $S_(1) = 1$ and thus, $S_(i) =(1- 1/B)^(i - 1)$. This is a geometric distribution with parameter $1/ B$, truncated at $B$.

 Thus, we can't have better than a $e/(e-1)$ competitive algorithm which we achieved above.
]

#slide(title:"Proving Stuff Using Yao")[
  Consider the following problem
  #framed(title: "Button Problem")[
    There are $m$ buttons and pressing the button $i$ has the cost $b_(i)$. Let $b_(1) <= b_(2) <= ... <= b_(m)$. Buttons beyond an index $1 <= j <= m$ are called 'target'. Pressing a 'target' button ends the game.
    
    We want to minimize the cost to end the game.
  ]
]
#slide(title: "Two Observations")[
  An algorithm for the Button Problem can be characterized by a series of buttons $s_1, s_2, dots, s_k$ we press.
  + For an ideal algorithm, $s_i > s_j <==> i > j$ or the fact that an ideal algorithm doesn't backtrack.
  + $s_i = i$ as if any of the index (which has non-zero probability of appearing) is missed, say $m < s_j$, we can force the algorithm to pay $b_(s_1) + dots + b_(s_j) > b_(s_j)$ in place of $b_m$. This could be arbitrarily bad.
]

#slide(title: "Some Math")[
  $
  &min_(a in cal(A)) EE(c(cal(X), a))\
  =& min_((s_1, s_2, dots, s_k)) sum_(i = 1)^k PP(cal(X) > s_(i-1)) b_(s_i) quad quad quad  "using observation 1"\
  $

  Consider the distribution (that was an arbitrary choice we have!) 
  $
  PP(cal(X) = j) = 1/e (1 - 1/e)^(j-1) => PP(cal(X) > j) = (1-1/e)^j
  $. 
  
  Then, our expression is:

  $
  =& min_((s_1, s_2, dots, s_k)) sum_(i = 1)^k (1- 1/e)^(s_(i-1)) b_(s_i)\
  =& sum_(i = 1)^m (1- 1/e)^(i-1) b_i quad quad quad "using observation 2"
  $


  Notice, the expected optimal cost is
  $
  &sum_(i = 1)^m b_i PP(cal(X) = i)\
  =& sum_(i=1)^m b_i 1/e (1 - 1/e)^(i-1)\
  =& 1/e sum_(i=1)^m b_i (1 - 1/e)^(i-1)
  $

  which is $e$ times the $"OPT"$. 
  
  Thus, we can't have a better than $e$ competitive online algorithm for this problem. 
]

#title-slide("Back To Ice Skating")

#slide(title: "Ice Skating Problem")[
  We will now formalize our initial problem.
  #framed(title: "Ice Skating Problem")[
    A person is trying our Ice Skating and the option to buy membership for $p_1, p_2, dots, p_n in ZZ union {oo}$ at cost $c_1, c_2, dots, c_n in RR$ respectively.

    Further assume, $p_i > p_j <==> c_i > c_j$.
  ]
]

#slide(title: "Prophet Algorithm")[
  If we reflected on our deepest wants and needs and our true personality and figured that we want to ice-skate for some $t$ days, we could simply use the fact that:
  $
  "OPT"(t) = min_(i) (c_i + "OPT"(t - p_i))
  $

  Note, the above can be solved quite quickly using standard dynamic programming.

  We will also point out that the function $"best"(b) = "maximum number of days one can purchase in cost" b$ can be computed using a similar recurrence
  $
  "best"(b) = max_(i) (p_i + "best"(b - c_i))
  $
]

#slide(title: "A Simple Deterministic Algorithm")[
  A classic idea is online algorithms is doubling the budget as we go on (we sort of did the same thing with buying the moment cumulative cost had exceeded in Ski-Rental). Consider:
```
for each round i = 0, 1, ...
  set budget to 2^i
  append best(budget) to solution
```

We claim this is 4-competitive.

#pagebreak()

Assume that $2^(i) < "OPT"(t) < 2^(i + 1)$. Then in the $i + 1$-th iteration, we will definitely be done. And in the worst case, the previous rounds wouldn't have covered $t$. Thus,
$
 "SOL"(t) & <= 2^(i + 1) + 2^(i) + ...+ 1 = 2^(i + 2) - 1 \ 
 => "SOL"(t) & <= 4"OPT"(t) \
$ 

Thus, the competitive ratio is atmost $4$.

 We can show that this is sharp by the construction:
 #figure(image("proof-by-image.png", height: 40%)) 
]

#slide(title: "Bring Out The Randomness")[
Suppose we didn't choose our starting point at $1$ and instead as $1.125$. Then, we would reach $9$, avoid the overshooting to 16 and end up with a ratio of $15/8 = 1.875$.

But the universe could then perhaps choose a different value (say $10$) to screw the ratio. Perhaps it is time that we bring out randomness?

Suppose our initial budget is $alpha in [1, 2]$ chosen uniformly.

```
choose α uniformly from [1,2]
for each round i = 0, 1, ...
  set budget to α * 2^i
  append best(budget) to solution
```

What is the ratio now?

#pagebreak()

Let $"OPT"(t) = 2^(k) x$ with $x in [1, 2]$.

For $alpha >= x$, our algorithm terminates in atmost $k$ rounds. The ratio is bounded by $frac(alpha(1 + 2 + ...+ 2^(k)), 2^(k) x) <= frac(2 alpha, x)$.

 For $alpha < x$, our algorithm terminates in atmost $k + 1$ rounds. The ratio is bounded by $frac(alpha(1 + 2 + ...+ 2^(k + 1)), 2^(k) x) <= frac(4 alpha, x)$.

 This would make the expected ratio: 
 $
 & 1/x (integral_(1)^(x) 4 alpha d alpha + integral_(x)^(2) 2 alpha d alpha) \ 
 =& 1/x [2(x^(2) - 1) +(4 - x^(2))] \ 
 =& x + 2/x
$

Which is bounded by $3$ for valid values of $x$.
]

#slide(title: "Exploiting Multiplicativity")[
  But could we do better? Well, we should not be choosing $alpha$ uniformly from $[1,2]$ if our goal is to be as close to the unknown $"OPT"$ in a multiplicative sense. It is sort of clearer by example, consider:
  ```
  choose α uniformly from [0,1]
  for each round i = 0, 1, ...
    set budget to 2^(α+i)
    append best(budget) to solution
  ```
  #pagebreak()

  Let $"OPT"(t) = 2^(k + x)$ with $x in (0, 1)$. 
  
  We have the initial budget $2^(alpha)$ with $alpha$ chosen uniformly from $[0, 1]$. Thus, our ratio is:
  
  If $alpha >= x$, our algorithm terminates in atmost $k$ rounds. The ratio is bounded by $2 dot 2^(alpha - x)$.

 If $alpha < x$, our algorithm terminates in atmost $k + 1$ rounds. The ratio is bounded by $4 dot 2^(alpha - x)$.

 This would make the expected ratio: 
 $
 & frac(1, 2^(x))(integral_(0)^(x) 4 dot 2^(alpha) d alpha + integral_(x)^(1) 2 dot 2^(alpha) d alpha) \ 
 =& frac(1, 2^(x))(frac(4, ln 2)(2^(x) - 1) + frac(2, ln 2)(2 - 2^(x))) \ 
 =& frac(2, ln(2)) \ 
 approx & 2.885
 $
]

#slide(title: "Why Double?")[
  However, one final thing worth noting: there is nothing sacred about doubling. 
  
  Suppose we scaled the budget by some $c$. That would give the expected ratio:

  #math.equation(block: true)[
$ & frac(1, 2^(x))(integral_(0)^(x) c^(2) dot c^(alpha) d alpha + integral_(x)^(1) c dot c^(alpha) d alpha) \ =& frac(1, 2^(x))(frac(c^(2), ln c)(c^(x) - 1) + frac(c, ln c)(c - c^(x))) \ =& frac(c, ln(c)) $
]

Which is minimized for $c = e$, giving the competitive ratio $e$.
#pagebreak()

This gives us the $e$ competitive algorithm:
  ```
  choose α uniformly from [0,1]
  for each round i = 0, 1, ...
    set budget to e^(α+i)
    append best(budget) to solution
  ```

  But could we do better? We claim that it is not possible.
]

#title-slide("Online Reductions")
#slide(title: "When Yao is too hard...")[
  Using the Yao's Principle seems very hard in this case. So what do we do? Well, we can borrow the optimality from a different problem via an online reduction.
  #framed(title: "Online Reduction")[
    We have an online reduction of $P$ to $Q$ if for any algorithm $cal(A)$ giving an online competitive ratio of $gamma$ for $Q$, there exists an algorithm $cal(A')$ giving an online competitive ratio of $gamma$ for $P$ which makes decisions without using any future information.
  ]

  Symbolically, $"OPT"_Q (t) < gamma "SOL"_(Q, cal(A)) (t) ==> exists cal(A') "s.t." "OPT"_P (t) < gamma "SOL"_(P, cal(A')) (t) + beta$

  As we want to show $e$ is optimal, we would perhaps like another problem with optimal ratio of $e$.
]

#slide(title: "Callback!")[
  Given an instance of the button problem $b_1 <= b_2 <= dots <= b_m$ and $j$, consider the Ice-Skating problem $(1, b_m), (2, b_m^2), dots, (b_m, b_m^(b_m))$ and $b_m^j$.
  
  If an algorithm buys membership $i$ in the ice-skating instance, we press the button with the maximum cost less than $i$. If the clicked button turns out to be a target button, we report to $cal(A)$ that the last skiing day has been reached and terminate the whole algorithm.
  
  However, we might never be able to click a target button with only this procedure since the algorithm may choose only “cheap” options. In order to ensure that the algorithm always terminates, we add the following condition. Once the total cost incurred becomes at least $b_m$, we click the last button $m$ and terminate.
  
  Other than the last case (which is absorbed by the additive factor), notice that our algorithms work with same ratios. Thus, $e$ is optimal.
]

#title-slide("Conclusion")

#slide(title: "History")[
  The field of online algorithms is a natural extension to the classical study of algorithms and had been considered since antiquity. After all, Uncertainty has belonged to every age, every moment. 

  In 1985, Sleator and Tarjan introduced the idea of competitive analysis to talk about caching.

  The *Ski-Rental Problem* was first solved in 1986 by Karlin, Manasse, Rudolph and Sleator under the name *'snoopy catching'* which is another hardware problem.

  The *Ski-Rental Problem* was introduced as a pedological tool in the 1994 paper "Competitive randomized algorithms for non-uniform problems" by Karlin, Manasse, McGeoch and Owicki.

  #pagebreak()

  The *Ice Skating Problem* is a natural generalization of the Ski-Rental Problem and is usually studied under the name *Multi-Option Ski Rental Problem*.
  
  The deterministic algorithm was given by Guiqing Zhang, Chung Keung Poon, Yinfeng Xu in 2011.

  The optimal randomized algorithm was given by Yongho Shin, Changyeol Lee, Gukryeol Lee, Hyung-Chan An in 2023.

  While I do use the same algorithms and achive the same bounds, most of the proofs were re-worked or rederived for pedological reasons.
]

#slide(title: "A Lot to Do")[
  I hope the talk made you think of some online problems you might have encountered (and perhaps you already have some idea on trying to solve them!).
]

#focus-slide([Thank You!\ Any Questions?])

#slide(title: "References")[
- _Shin, Y., Lee, C., Lee, G., & An, H.-C. (2023)._ *Improved Learning-Augmented Algorithms for the Multi-Option Ski Rental Problem via Best-Possible Competitive Analysis.* Proceedings of the 40th International Conference on Machine Learning (ICML), 31539–31561.
-  _Zhang, G., Poon, C. K., & Xu, Y. (2011)._ *The Ski-Rental Problem with Multiple Discount Options.* Information Processing Letters.
- _Molinaro, M., & Fernandes, M. L. S._ *Lecture 1: Online Algorithms.*
- _Singla, S._ *Lecture 8: Hardness: Yao’s Minimax Lemma.*
- _Yao’s Principle._ *Wikipedia*, 2026.

]

