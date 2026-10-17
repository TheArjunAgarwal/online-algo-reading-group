#import "@preview/typslides:1.3.4": *
#import "@preview/deckz:0.3.1"

// Project configuration
#show: typslides.with(
  ratio: "16-9",
  theme: "bluey",
  font: "Lexend",
  font-size: 20pt,
  link-style: "color",
  show-progress: true,
)

// The front slide is the first slide of your presentation
#front-slide(
  title: [Meeting 1:\ Introduction + Ski-Rental Problem],
  subtitle: [],
  authors: "Arjun Agarwal, BSc III",
  info: [Online Algorithms Reading Group],
)

#table-of-contents()

#title-slide("Introduction")

#slide(title: "Ski-Rental Problem")[
  Let's start in media-res
  #framed(title: "Ski-Rental Problem")[
  A person is planning to try skiing out. They can rent skis out for \$1 and buy a pair for \$B.
  ]

  Can people give me some ideas of what we could do?
]

#slide(title: "What are algorithms?")[
Two undeniably true things about the human experience:
+ We are absolutely surrounded by problems
+ Our time and resources are far too limited to spend forever solving them

*This is the entire motivation for the study of algorithms.*

Long before computers existed, people developed algorithms, they are *literally a series of steps to solve a problem* for arithmetic, navigation, voting, logistics and trade among variety of topics.

Computers simply gave us the ability to apply those ideas at otherwise impossible scales.
]

#slide(title : "Online Algorithms")[
While in the classical setting, an algorithm is given all the information upfront. For example: 
  - a route finding algorithm usually takes the whole map as the input before computing the shortest route.
  -  a voting algorithm takes all the votes as input before telling us the winner(s).
  -  a packing algorithm takes the size of goods and space in ships as input before giving us an optimal packing scheme.

But in many real-world settings, we have to make decisions under uncertainty.

This uncertainty might stem from incomplete information, changing environments or unpredictable events.

This subfield of algorithms, named *Online Algorithms* is what we want to tackle in this reading group.
]


#slide(title: "Talking about Online Algorithms")[
  While in classical algorithms, we measure the efficiency of an algorithm by the time it takes or space it consumes, such a measure seems insufficient for talking about online algorithms.

  I could make an $O(1)$ algorithm for ski-rental which just buys on day 1. What does that even tell me about it's performance?

  One natural idea is to compare its performance against a hypothetical algorithm that knew the future.
]

#slide(title: "Regret")[
  Let $"OPT"(sigma)$ be the best a prophetic algorithm could perform given an instance $sigma$ of an online problem. In the ski-rental problem, this would be equal to the amount of money spent by an algorithm that already knew how long one would ski.
  
  Let $cal(A)(sigma)$ be the performance of our online algorithm $cal(A)$.

  We say $R_(cal(A)) = max_(sigma) |"OPT"(sigma) - cal(A)(sigma)|$ is the regret. We usually want the regret to be sublinear so that when normalized by $|sigma|$, it goes to $0$.

  This is often not the case for most online problems. Although, $0$ regret is possible with the help of *learning* and *experts*, whatever those terms mean.
]

#slide(title: "Competitive Analysis")[
    Another metric we usually use is *competitive ratio*. 
    
    For a minimization problem, it is defined as:
  $
  mu_(cal(A)) = max_(sigma) (cal(A)(sigma))/("OPT"(sigma))
  $

  For a maximization problem, it is defined as:
  $
  mu_(cal(A)) = min_(sigma) (cal(A)(sigma))/("OPT"(sigma))
  $

  We will talk about some problems with competitive analysis towards the end.
]

#title-slide("Ski-Rental Problem")

#slide(title:  [Computing $"OPT"$])[
  We can compute $"OPT"$ pretty easily in this case. If we know that we would ski for $n$ days, $"OPT"(n) = min(n, B)$ where we buy if $n > B$ and rent otherwise.
]

#slide(title: "Naive Online Algorithm")[
  A naive online algorithm is to buy a pair the $B$th time you go to Ski.
  
  If you get bored before the $B$th ski, you spent as little as possible. On the other hand, if you end up skiing more than $B$ times, you spent \$(2B - 1) over a 'Prophet' spending \$$B$. That is almost twice as much. Could we do better?

  Making the purchase at a different day $alpha in [0,B]$ doesn't seem to work any better as well as if we end up skating $alpha$ days, we have overpaid by a ratio of $
  
  (B + alpha - 1)/(alpha) = (B-1)/alpha + 1 <= 2 - 1/B
  $

  This shows no deterministic algorithm can achieve a competitive ratio better than $2$.
]

#slide(title: [Flipping #strike[the table] some coins])[
  We created a 'bad' bound for our algorithm by choosing a specific value. While we can't stop the universe from being mean, we can be a little random and make it harder for us to be caged into a worst case.

  Consider this scheme for $B = 10$: On the 8th ski trip, you flip a coin. If it turns up heads, you buy skis now otherwise you buy it on the 10th trip. This performs better on average.

  - If you call it quits before the 8th trip, it's the same as 'Prophet'. 
  - If you quit after the 8th trip, you spend $(8 + (10 + 7))/2 = 12.5$ in comparison to the Prophet's $8$ for a ratio of $1.56$. 
  - If you quit after the 9th trip, you spend $(9 + 17)/2 = 13$ in comparison to a Prophet's $9$ for a ratio of $1.44$. 
  - If you make more than 10 trips, you spend $(19 + 17)/2 = 18$ in comparison to a Prophet's $10$ for a ratio of $1.8$.
]

#slide(title: [Flipping #strike[the table] some coins])[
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

#title-slide("Conclusion")

#slide(title: "Beyond Worst Case")[
  Notice that Competitive Ratio is very punishing. An algorithm could be optimal almost everywhere but if it is bad for even 1 input, we will call the entire algorithm bad.

  This is perhaps due to the lack of assumptions. We essentially do not make any assumptions regarding the input sequence. Consequently, our assumptions cannot be wrong.
  
  In the ski-rental problem, we motivated the uncertainty by the fact that we do not know in advance how much we like skiing or what the weather will be like. In either case, we probably do have some information in advance. After going skiing once or twice, we learn how much we like it and how often we will probably go again. A weather forecast may not be entirely accurate but also gives us information to be taken into consideration.
]

#slide(title: "Stochastic Optimization")[
Consider the model where we are at a resort for $T$ days and every morning we flip a coin. If it turns up heads, we go skiing and if it turns up tails, we don't.

It is quite easy to show (as we shall sometime later) that if the coin turned up head the first time on day $t = 1$, we buy if $T - t + 1 >= 2B$ and rent all throughout otherwise.

Notice, this is distinct from the competitive analysis approach as we either buy ar some point or rent forever.
]

#slide(title: "Online Algorithm with predictions")[
  Suppose that there is a blackbox (say your mom) who predicts you'll go skiing for $hat(L)$ days. Suppose the true length is $L$.

  In that case ... (board!)
]

#slide(title: "Conclusion")[
A problem for future Arjun.
]