#import "@preview/typslides:1.3.4": *
#import "@preview/deckz:0.3.1"

#let endproof = align(right, [$qed$])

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
  title: [Meeting 2:\ List Accessing, Paging + Metrical Task Systems],
  subtitle: [],
  authors: "Arjun Agarwal, BSc III",
  info: [Online Algorithms Reading Group],
)

#table-of-contents()

// =====================================================================
//  PART 1: LIST ACCESSING
// =====================================================================

#title-slide("List Accessing")

#slide(title: "Definitions")[
  #framed(title: "List Accessing Problem")[
  We maintain a list of $l$ items. A request sequence $sigma = sigma_1, dots, sigma_n$ arrives online. To serve a request to item $x$, we walk down the list: if $x$ is at position $i$, the cost is $i$.

  After the access, we may rearrange the list:
  - *Free exchange:* move the accessed item $x$ any number of places towards the front, at no cost.
  - *Paid exchange:* swap any two adjacent items at cost $1$.
  ]
]

#slide(title: "A Small Example")[
  List $(a, b, c)$ and requests $sigma = c, c, b$.

  - *Never rearrange:* costs $3 + 3 + 2 = 8$.
  - *Move the accessed item to the front:* $c$ costs $3$, list becomes $(c, a, b)$; $c$ costs $1$; $b$ costs $3$. Total $7$.
  - *Prophet:* knows $b$ comes after the $c$'s, so it plays $(c, b, a)$ after the first access. Total $3 + 1 + 2 = 6$.

  Rearranging is a bet on the future: moving an item forward helps if it is requested again soon but hurts everyone it jumps over.

  As before, we compare against $"OPT"(sigma)$, the cost of the best offline strategy (which is allowed to use paid exchanges too).
]

#slide(title: "Some Natural Algorithms")[
  After accessing an item $x$ at position $i$:

  - *Move-To-Front (MTF):* move $x$ to the front.
  - *Transpose:* swap $x$ with the item right in front of it.
  - *Frequency Count (FC):* keep a counter per item, and keep the list sorted by decreasing count.

  All of these are special cases or cousins of a family:

  #framed(title: [$"Move"(j)$])[
  After accessing $x$ at position $i$, move $x$ forward by $j$ places, i.e., to position $max(1, i - j)$.
  ]
]

#slide(title: [Competitive Ratio of $"Move"(j)$])[
  #framed(title: "Theorem (Sleator–Tarjan '85)")[
  $"Move"(l-1) = $ MTF is $2$-competitive. In fact $"MTF"(sigma) <= (2 - 1/l) dot "OPT"(sigma) + O(l^2)$.
  ]

  *Proof: a potential function.* Compare MTF's list with OPT's list, and let
  $
  Phi = \#{(a, b) : a "before" b "in MTF's list, but" b "before" a "in OPT's list"}
  $

  We will show that for every request, the *amortized* cost satisfies
  $
  "cost"_"MTF" + Delta Phi <= 2 dot "cost"_"OPT" - 1.
  $
]

#slide(title: "Proof: One Request")[
  Request to $x$. Say $x$ is at position $k$ in MTF's list and at position $i$ in OPT's list.

  Among the $k - 1$ items in front of $x$ in MTF's list, let $p$ of them also precede $x$ in OPT's list. Then $p <= i - 1$.

  MTF moves $x$ to the front:
  - for the $p$ items that also precede $x$ in OPT: a new inversion each, so $+p$.
  - for the $k - 1 - p$ items that follow $x$ in OPT: an inversion disappears each, so $-(k - 1 - p)$.

  $
  "cost"_"MTF" + Delta Phi = k + p - (k - 1 - p) = 2p + 1 <= 2i - 1.
  $

  *OPT's rearrangements:* a paid swap creates at most one inversion (amortized cost $<= 1$ for MTF). A free exchange moves $x$ forward, but $x$ is already in front in MTF, so this never creates inversions.
]

#slide(title: "Proof: Summing Up")[
  Summing over all requests (and OPT's paid exchanges):
  $
  "MTF"(sigma) <= 2 dot "OPT"(sigma) - n + Phi_0 - Phi_n <= 2 dot "OPT"(sigma) - n + binom(l, 2).
  $

  Since OPT can always do at most as well as the best static list, $"OPT"(sigma) <= l n$, i.e., $n >= "OPT"/l$. So
  $
  "MTF"(sigma) <= (2 - 1/l) dot "OPT"(sigma) + binom(l, 2).
  $

  #align(right, [$qed$])

  Notice we never needed to know what OPT does. The potential function simply charges MTF's work against 'disagreement' between the two lists.
]

#slide(title: [What about $"Move"(j)$ for Small $j$?])[
  Let's try to hurt $"Move"(j)$ with $1 <= j <= l - 1$: always request the *last* item of the list.

  - The accessed item jumps from position $l$ to $l - j$; everything in between shifts back by one.
  - So the last $j + 1$ positions always hold the same set $S$ of $j+1$ items, and the requests just cycle through $S$.
  - $"Move"(j)$ pays $l$ on every request.
  - OPT puts $S$ at the front once (a constant cost), then pays about $(j + 2)/2$ per request (cyclic order, static list).

  $
  "Move"(j) "is at least" (2l)/(j + 2) "-competitive."
  $

]

#slide(title: [Optimality of $"Move"(l-1)$ (MTF)])[
  #framed(title: "Theorem")[
  Every deterministic online algorithm has competitive ratio at least $2 - 2/(l+1)$.
  ]

  *Proof.* Adversary: always request the last item of the algorithm's current list. Any deterministic ALG pays $l$ per request, so $"ALG"(sigma) = n l$.
#pagebreak()
  For OPT, consider the $l!$ static lists. A uniformly random static list pays on average $(l+1)/2$ per request, so *some* static list pays at most $n (l+1)/2$. Moving to it costs at most $binom(l, 2)$ once. Thus
  $
  "OPT"(sigma) <= n (l + 1)/2 + binom(l, 2) arrow.r.long_(n -> oo) "ratio" >= (2l)/(l + 1) = 2 - 2/(l+1)
  $
  
  #endproof

  This also implies MTF is an optimal deterministic algorithm.
]

#slide(title: "Enter Randomization")[
  As with ski-rental, randomization should help: the adversary can no longer put the request at the algorithm's last item.

  Recall our adversary is *oblivious*: it doesn't see our coin flips.

  #framed(title: "Yao's Principle for Competitive Ratios")[
  If there is a distribution over request sequences such that every deterministic algorithm has cost $bb(E)["ALG"] >= c dot bb(E)["OPT"] - O(1)$, then no randomized algorithm is better than $c$-competitive against an oblivious adversary.
  ]
]

#slide(title: [Randomized Lower Bound: $3/2$])[
  #framed(title: "Theorem (Teia '93)")[
  No randomized list-update algorithm is better than $3/2$-competitive (as $l -> oo$) against an oblivious adversary.
  ]

  The proof is Yao's principle applied to a cleverly chosen random sequence in which each request is uniform among the $l$ items.

  We won't reproduce the whole calculation (it's a careful counting argument), but this is the same pattern as ski-rental:
  + choose a distribution that makes *all* deterministic algorithms look alike,
  + compute what the prophet gets.
]

#slide(title: "A Useful Tool: The Pairwise View")[
  The cost of a request to $x$ is
  $
  1 + \#{y : y "is in front of" x}.
  $
  So for any algorithm, total cost $= n + sum_({x, y}) "cost"_(x y)$.

  Say an algorithm has the *pairwise property* if the relative order of $x$ and $y$ depends only on the requests to $x$ and $y$.

  For such algorithms, $"OPT"$ restricted to each pair can't be better than the best strategy on a list of just *two* items. Hence:

  #framed(title: "Reduction to two items")[
  If $"ALG"_(x y) <= c dot "OPT"_(x y)$ on every two-item list, then $"ALG"(sigma) <= n + c sum "OPT"_(x y) <= c dot "OPT"(sigma)$.
  ]
]

#slide(title: "The TIMESTAMP Algorithm")[
  #framed(title: "TIMESTAMP(0) (Albers '98)")[
  When $x$ is requested, find the first item $y$ in front of $x$ that has been requested *at most once* since the last request to $x$. Insert $x$ immediately in front of $y$. If there's no such $y$, or if $x$ is requested for the first time, do nothing.
  ]

  It's a deterministic, 'history aware' version of MTF: $x$ jumps over $y$ only if $x$ has been requested more recently than *the second to last* request to $y$.
]

#slide(title: "TIMESTAMP: Analysis")[
  #framed(title: "Theorem (Albers '98)")[
  TIMESTAMP(0) is $2$-competitive.
  ]

  It's pairwise, so look at two items $x, y$ and write the projected sequence as runs, $x^(r_1) y^(r_2) x^(r_3) dots$

  A request to $x$ with $y$ in front costs $1$. What does TS do in an $x$-run after a $y$-run of length $r$?
  - $r = 1$: $x$ jumps in front of $y$ at its first request (cost $1$).
  - $r >= 2$: $x$ stays behind at its first request (cost $1$), but at its second request, $y$ has been requested $0$ times since, so $x$ jumps (cost $1$ again).

  So TS pays at most $2$ per run. A case analysis over three consecutive runs $(r_(j-2), r_(j-1), r_j)$ shows OPT pays at least half as much on each window. Tight example: $x y x y dots$ costs TS $1$ per request but OPT $1/2$.

  #align(right, [$qed$])
]

#slide(title: "The BIT Algorithm")[
  #framed(title: "BIT (Reingold–Westbrook–Sleator '94)")[
  Every item $x$ gets a bit $b(x)$, initialised uniformly and independently at random. When $x$ is requested, *flip* $b(x)$. If $b(x)$ is now $1$, move $x$ to the front. Otherwise leave it.
  ]

  Only $l$ random bits are used, once, at the start! Everything afterwards is deterministic.
]

#slide(title: "BIT: Analysis")[
  #framed(title: "Theorem (Reingold–Westbrook–Sleator '94)")[
  BIT is $7/4$-competitive against an oblivious adversary.
  ]

  Using the pairwise reduction, it suffices to understand a two-item list. The state is (who's in front, $b(x)$, $b(y)$), and the transitions are determined by the projected sequence, with the initial bits random.

  A potential function over these (random) states shows that, for every projected sequence,
  $
  bb(E)["BIT"_(x y)] <= 7/4 dot "OPT"_(x y) + O(1).
  $

  The sharpness of $7/4$ arises from the worst mix between sequences like $x y x y dots$ (where randomization helps most) and short runs (where BIT can be 'unlucky'). A full proof is a table of cases which we don't construct here. #align(right, [$qed$])
]

#slide(title: "Notes: What We Know and Don't Know")[
  - *Combining BIT and TIMESTAMP:* run BIT with probability $4/5$ and TIMESTAMP(0) with probability $1/5$ (coin flipped once). Both are pairwise, so the expected cost on any pair is a weighted average, and the sequences that hurt BIT are different from those that hurt TS. This gives $8/5 = 1.6$ (Albers–von Stengel–Werchner '95).
  - Albers' TIMESTAMP(p) (move to front with probability $p$) achieves the golden ratio $(1 + sqrt(5))/2 approx 1.618$ at $p = (3 - sqrt(5))/2$.
  - *Open:* the gap $[1.5, 1.6]$ is still there. Is there a $1.5$-competitive algorithm, or a better lower bound?
  - *Offline is hard:* computing $"OPT"$ for list update is NP-hard (Ambühl 2000), while a dynamic program solves it in time $O(2^l (l-1)! n)$ (Reingold–Westbrook).
]

// =====================================================================
//  PART 2: PAGING
// =====================================================================

#title-slide("Paging")

#slide(title: "Paging: The Problem")[
  #framed(title: "Paging")[
  There is a slow memory of $N$ pages and a fast cache holding $k < N$ pages. Requests $sigma_1, dots, sigma_n$ to pages arrive online.
  - If the page is in the cache, it's a *hit* and costs $0$.
  - Otherwise it's a *fault*: the page is brought into the cache, some page is evicted (cost $1$).
  ]

  The goal is to minimize the number of faults. The only decision: *whom to evict*.

  Without loss of generality algorithms are *lazy* (demand paging): they only fetch a page when it's requested. Any algorithm can be made lazy without increasing its cost.

  Applications: CPU caches, virtual memory in operating systems, CDNs and web caches, database buffer pools.
]

#slide(title: "Offline: Belady's LFD")[
  Suppose we know the whole sequence. What should we evict?

  #framed(title: "Longest-Forward-Distance (Belady '66)")[
  On a fault, evict the page in the cache whose next request is *furthest in the future* (or never). LFD is an optimal offline algorithm.
  ]

  #pagebreak()

  *Proof by exchange argument.* Take an optimal lazy algorithm that agrees with LFD for the first $t$ steps. At the next fault, LFD evicts $p$ (furthest next use) while the optimal algorithm evicts $q$ instead, whose next request comes earlier.

  Modify it to evict $p$ and keep $q$ at that step, then follow the original until the two caches realign: this happens when $p$ is evicted by the original, or when $q$ is requested (where the modified version has a hit, the original has a fault). The modified version is never worse, and agrees with LFD for one more step. Now we can induct to finish the proof. #align(right, [$qed$])
]

#slide(title: "Deterministic Lower Bound")[
  #framed(title: "Theorem")[
  Every deterministic online paging algorithm has competitive ratio at least $k$.
  ]

  *Proof.* Use only $k + 1$ pages. At each step, request the page that is *not* in ALG's cache. ALG faults on every request: $"ALG"(sigma) = n$.

  #pagebreak()

  OPT (run LFD): after a fault, it evicts the page whose next request is furthest. Among the $k$ other pages, all $k$ get requested before that page, so the next fault occurs at least $k$ requests later. So $"OPT"(sigma) <= n/k$.

  $
  "ALG"(sigma) / "OPT"(sigma) >= k.
  $

  #align(right, [$qed$])
]

#slide(title: "Belady's Anomaly")[
  Is more cache always better? For *OPT*, of course. For online algorithms:

  FIFO (evict the page that has been in the cache longest) on the sequence
  $
  1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5
  $

  - with $k = 3$ pages of cache: *9 faults*
  - with $k = 4$ pages of cache: *10 faults*

  A bigger cache made things worse!

  An algorithm is a *stack algorithm* if for every sequence, the cache of size $k$ is always a subset of the cache of size $k + 1$. Stack algorithms can never show the anomaly. LFD, LRU and LFU are stack algorithms; FIFO is not.
]

#slide(title: "LRU and LFU")[
  Two very natural policies:

  - *LRU (Least Recently Used):* evict the page whose last request was the longest time ago. (The paging counterpart of MTF.)
  - *LFU (Least Frequently Used):* evict the page that has been requested the fewest times. (The counterpart of Frequency Count.)

  Both rely on a prediction about the future: 'what was popular recently is popular soon'. LRU bets on *recency*, LFU bets on *frequency*.

  Which bet is safe? Let's think about the worst case.
]

#slide(title: [LRU is $k$-Competitive])[
  #framed(title: "Theorem (Sleator–Tarjan '85)")[
  LRU is $k$-competitive: $"LRU"(sigma) <= k dot "OPT"(sigma) + k$.
  ]

  *Proof.* Cut $sigma$ into *phases*: each phase is a maximal block containing requests to exactly $k$ distinct pages (the next phase starts at the request to the $(k+1)$st distinct page).
#pagebreak()
  - *LRU faults at most $k$ times per phase.* Within a phase, once a page is requested it's among the $k$ most recently used distinct pages for the rest of the phase, so it isn't evicted again.
  - *OPT faults at least once per phase (shifted).* Right after the first request of a phase, the page $p$ is in OPT's cache. The rest of the phase and the first request of the next phase contain $k$ distinct pages different from $p$, so they can't all be in a cache of size $k$ that contains $p$.

  Hence $"LRU" <= k dot (\#"phases") <= k ("OPT" + 1)$.
  #align(right, [$qed$])
]

#slide(title: "LFU is Not Competitive")[
  Let $m$ be huge. Request $p_1, dots, p_(k-1)$ each $m$ times, then alternate between two new pages $x, y, x, y, dots$ for $m$ more requests.

  - *LFU* holds the $k - 1$ pages with high counts forever, and has a *single* slot left. $x$ and $y$ keep evicting each other: a fault on *every* request, i.e., $m$ faults.
  - *OPT* evicts one of the $p_i$ once, keeps both $x$ and $y$: only $O(k)$ faults.

  The ratio is unbounded as $m -> oo$.
]

#slide(title: "Optimality of LRU")[
  Putting the two bounds together:
  - every deterministic algorithm is $>= k$-competitive,
  - LRU is $k$-competitive.

  So LRU is *optimal* among deterministic algorithms, as are FIFO and FWF (flush when full) and, in fact, every 'marking' algorithm (one that never evicts a page requested in the current phase).

  That's a bit unsatisfying! In practice LRU is far better than FIFO, but competitive analysis can't tell them apart. We will come back to this in the notes.

  For now, let's see what randomization buys us. The answer: $k$ drops to about $ln k$.
]

#slide(title: [Randomized Lower Bound: $H_k$])[
  #framed(title: "Theorem (Fiat–Karp–Luby–McGeoch–Sleator–Young '91)")[
  No randomized paging algorithm is better than $H_k = 1 + 1/2 + dots + 1/k$-competitive against an oblivious adversary.
  ]

  Use Yao's principle with $k + 1$ pages. The request sequence is i.i.d. uniform over the $k + 1$ pages.

  *Any* deterministic algorithm has exactly one page missing from its cache, which is requested with probability $1/(k+1)$ at each step. Hence
  $
  bb(E)["ALG"] = n/(k+1).
  $

  What can OPT achieve? Let's run LFD and study the time between two of its faults.
]

#slide(title: "Coupon Collector's Problem")[
  After a fault on page $p$, LFD evicts the page $q$ among the other $k$ cached pages whose next request is furthest. So the *next fault* happens when $q$ is requested, which is when *all $k$ pages other than $p$ have been requested at least once*.

  This is the coupon collector's problem. With $k$ target pages out of $k + 1$ equally likely pages: if $j$ targets are still unseen, the next new one arrives after $(k+1)/j$ draws in expectation. So
  $
  bb(E)["time between OPT's faults"] = sum_(j=1)^(k) (k+1)/j = (k + 1) H_k.
  $

  (In the standard version with $m$ coupons, the expected time to see all of them is $m H_m$.)
]

#slide(title: "Elementary Renewal Theorem")[
  The times between consecutive faults of OPT are i.i.d. with mean $mu = (k+1) H_k$. We want to turn this into 'faults per request'.

  #framed(title: "Elementary Renewal Theorem")[
  If $N(n)$ counts the renewals up to time $n$ of a renewal process with i.i.d. inter-arrival times of mean $mu < oo$, then
  $
  bb(E)[N(n)] / n -> 1/mu "as" n -> oo.
  $
  ]
#pagebreak()
  Hence $bb(E)["OPT"] approx n / ((k+1) H_k)$.

  $
  (bb(E)["ALG"]) / (bb(E)["OPT"]) -> (n / (k+1)) / (n / ((k+1) H_k)) = H_k.
  $

  By Yao's principle, no randomized algorithm beats $H_k$.

  #align(right, [$qed$])
]

#slide(title: "The MARKING Algorithm")[
  Can we match $H_k$ (up to constant) with a simple algorithm?

  #framed(title: "MARKING (Fiat et al. '91)")[
  Each page in the cache is *marked* or *unmarked*. At the start, all pages are unmarked.
  - *Request to a page in cache:* mark it.
  - *Fault:* if all pages in cache are marked, unmark all of them (new phase). Evict a page chosen *uniformly at random among the unmarked* pages, bring in the new page and mark it.
  ]
]

#slide(title: "MARKING: Analysis (1/3)")[
  #framed(title: "Theorem (Fiat et al. '91)")[
  MARKING is $2 H_k$-competitive against an oblivious adversary.
  ]

  Use the same phase partition as for LRU. At the start of phase $i$, the cache contains exactly the $k$ pages requested in phase $i - 1$.

  Call a page requested in phase $i$ *new* if it wasn't requested in phase $i - 1$, and *old* otherwise. Let $m_i$ be the number of new pages in phase $i$.

  - MARKING faults on all $m_i$ new pages.
  - MARKING may also fault on an *old* page, if it was evicted earlier in the phase to make room for a new page (or another old one).
]

#slide(title: "MARKING: Analysis (2/3)")[
  Look at the $j$-th old page requested in phase $i$ (a fixed page; $j <= k - m_i$), at the moment of its first request in this phase. Say $ell <= m_i$ new pages have been requested so far.

  - All requested pages so far in this phase ($j - 1$ old and $ell$ new) are marked, hence still in cache.
  - The remaining $k - j + 1$ 'stale' old pages (including ours) share the other $k - (j - 1) - ell$ slots. So exactly $ell$ of them are *not* in cache.
  - By symmetry (random evictions), those $ell$ missing pages form a uniformly random subset of the stale pages.

  $
  PP("our page is missing") = ell / (k - j + 1) <= m_i / (k - j + 1).
  $
  
  #pagebreak()

  Summing over $j$:
  $
  bb(E)["faults on old pages"] <= sum_(j=1)^(k - m_i) m_i/(k - j + 1) = m_i (H_k - H_(m_i)).
  $
]

#slide(title: "MARKING: Analysis (3/3)")[
  Total expected faults in phase $i$:
  $
  bb(E)["MARK"_i] <= m_i + m_i (H_k - H_(m_i)) <= m_i H_k
  $

  *OPT:* phases $i$ and $i + 1$ together request $k + m_(i+1)$ distinct pages, and OPT's cache held only $k$ pages at the start of phase $i$. So
  $
  "OPT"_i + "OPT"_(i+1) >= m_(i+1).
  $
  Summing over $i$: $2 dot "OPT" >= sum_i m_i - k$.

  Therefore
  $
  bb(E)["MARK"] <= H_k sum_i m_i <= 2 H_k dot "OPT" + k H_k.
  $
  #align(right, [$qed$])
]

#slide(title: "Notes: Beyond MARKING")[
  - *Optimal randomized algorithms:* PARTITION (McGeoch–Sleator '91) achieves exactly $H_k$, and EQUITABLE (Achlioptas–Chrobak–Noga 2000) achieves it with a much simpler description. MARKING is in fact $(2 H_k - 1)$-competitive: the factor $2$ is almost tight for it.
  - *Resource augmentation:* if OPT has a cache of size $h <= k$ and LRU has $k$, then LRU is $k/(k - h + 1)$-competitive (Sleator–Tarjan). With $k = 2h$, that's about $2$! This explains why LRU performs so well in practice.
  - *Models of locality:* the access-graph model (Borodin–Irani–Raghavan–Schieber), and Albers–Favrholdt–Giel's concave analysis, separate LRU from FIFO.
  - *Weighted and generalized caching:* pages with different fetch costs or sizes admit $O(log k)$-competitive randomized algorithms (Bansal–Buchbinder–Naor).
]

// =====================================================================
//  PART 3: METRICAL TASK SYSTEMS
// =====================================================================

#title-slide("Metrical Task Systems")

#slide(title: "Metrical Task Systems: The Definition")[
  #framed(title: "Metrical Task System (Borodin–Linial–Saks '87)")[
  A metric space $(S, d)$ of $n$ *states*, and a starting state $s_0$. A sequence of *tasks* $tau_1, tau_2, dots$ arrives online, each a cost vector $tau_t : S -> [0, oo]$.

  On seeing $tau_t$, the algorithm moves from its current state $s_(t-1)$ to a state $s_t$ and pays
  $
  d(s_(t-1), s_t) + tau_t (s_t).
  $
  ]

  *Move* costs distance, *stay* costs the task's price at where you stand. An infinite cost forbids a state.

  The offline optimum picks the cheapest path $s_0, s_1, dots, s_T$ with full knowledge: easy by dynamic programming in $O(T n^2)$ time.

  It's an extremely general model of 'online decisions with switching costs'.
]

#slide(title: "List Accessing is an MTS")[
  - *States:* all $l!$ orderings of the list.
  - *Distance:* $d(pi, pi')$ is the minimum number of adjacent swaps to go from $pi$ to $pi'$ (the number of pairwise disagreements).
  - *Task for a request to $x$:* $tau(pi) = $ the position of $x$ in $pi$.

  What about free exchanges? Moving $x$ from position $i$ to position $j < i$ with paid swaps first costs $i - j$, and then the access costs $j$: the total is $i$, exactly the cost of accessing at $i$ and moving for free.

  So 'free exchanges' are exactly simulated by 'move first, then pay', which is how MTS works.

  List accessing is an MTS with $n = l!$ states.
]

#slide(title: "Paging is an MTS")[
  - *States:* all cache contents, i.e., the $binom(N, k)$ subsets of $k$ pages.
  - *Distance:* $d(A, B) = |A without B|$, the number of pages to fetch to turn $A$ into $B$.
  - *Task for a request to page $p$:*
  $
  tau(A) = cases(0 & "if" p in A, oo & "otherwise").
  $

  A request to $p$ forces us to move to a configuration that contains $p$, which costs exactly one fetch (if $p$ is missing), and the evicted page is our choice.

  So paging is an MTS on the *uniform-like* metric $d(A, B) = |A without B|$, with $binom(N, k)$ states.

  This is the first hint that MTS results can't be too good for specific problems: they must work for *all* of them.
]

#slide(title: "Deterministic Lower Bound")[
  #framed(title: "Theorem (Borodin–Linial–Saks '87)")[
  For any $n$-point metric space, every deterministic MTS algorithm has competitive ratio at least $2n - 1$.
  ]

  *Idea (uniform metric, all distances $1$).* Let $epsilon > 0$ be tiny. At every step, the adversary puts cost $epsilon$ on ALG's *current* state, and $0$ on all others.

  - ALG either stays (and pays $epsilon$ on that state) or moves (cost $1$).
  - Continue until every state has accumulated total cost about $1$ (i.e., ALG has been 'chased' out of every state).
  - ALG paid at least $n$ in task costs plus at least $n - 1$ in moves: about $2n - 1$.
  - Meanwhile staying put costs OPT only about $1$.
]

#slide(title: "Work Functions")[
  How to design an algorithm that matches $2n - 1$? Look at what OPT would have done.

  #framed(title: "Work function")[
  $w_t (s) = $ the minimum cost of serving $tau_1, dots, tau_t$ offline and ending in state $s$. Formally, $w_0(s) = d(s_0, s)$ and
  $
  w_t (s) = min_(x in S) (w_(t-1)(x) + tau_t (x) + d(x, s)).
  $
  ]
  Notice $"OPT" = min_s w_T (s)$.
]

#slide(title: "The Work Function Algorithm (WFA)")[
  #framed(title: "WFA")[
  After the $t$-th task, move to the state
  $
  s_t = arg min_(s " supported") (w_t (s) + d(s_(t-1), s))
  $
  where $s$ is *supported* if $w_t(s) = w_(t-1)(s) + tau_t(s)$ (OPT could have *served* the task at $s$, rather than arriving afterwards).
  ]
]

#slide(title: "Optimality of WFA")[
  #framed(title: "Theorem (Borodin–Linial–Saks '87)")[
  WFA is $(2n - 1)$-competitive on every $n$-point metric space. It matches the lower bound, so WFA is optimal.
  ]

  *Proof outline* (the 'extended cost' technique).
  + Since $w_T$ is $1$-Lipschitz, $sum_s w_T(s) <= n dot min_s w_T(s) + O(1) = n dot "OPT" + O(1)$. So the total growth of $sum_s w_t(s)$ over time, the *extended cost*, is at most $n dot "OPT"$.
  +  WFA's cost in each step is at most twice the growth of $sum_s w_t(s)$ in that step, up to a telescoping term; in total $"WFA" <= 2 dot "extended cost" - "OPT" + O(1)$.
  + Combining: $"WFA" <= (2n - 1) "OPT" + O(1)$.
]

#slide(title: "Randomized Lower Bound")[
  Randomization should help once more. How much?

  - *Uniform metric:* take the paging lower bound with $k = n - 1$ (a state = 'the missing page'). This gives $H_(n-1)$: so $Omega(log n)$.
  - *Every $n$-point metric:* $Omega(log n)$. (Bubeck–Coester–Rabani 2022 closed the gap from $Omega(log n / log log n)$, so this universal bound is tight.)
  - *Some metrics:* $Omega(log^2 n)$ (also Bubeck–Coester–Rabani, STOC 2023).

  So the randomized MTS competitive ratio is *exponentially* better than the deterministic $2n - 1$, but it's not always $Theta(log n)$: some metrics are inherently harder.
]

#slide(title: "The RAND-MTS Algorithm (Uniform Metric)")[
  Let's design a randomized algorithm for the uniform metric (all distances $1$), essentially MARKING for MTS. Keep a counter $c(s)$ per state.

  #framed(title: "RAND-MTS (Borodin–Linial–Saks)")[
  Work in phases. At the start of a phase, set all $c(s) = 0$ and move to a uniformly random state.

  On task $tau_t$: add $tau_t(s)$ to $c(s)$ for all $s$. A state is *dead* when $c(s) >= 1$.
  - If our state dies, jump to a uniformly random *alive* state.
  - If all states are dead, a new phase begins.
  ]

  It's the same story as before: a dead state is a 'marked' page, and we flee only when forced.
]

#slide(title: "RAND-MTS: Analysis")[
  #framed(title: "Theorem")[
  RAND-MTS is $2 H_n$-competitive on the uniform metric.
  ]

  *OPT pays $>= 1$ per phase.* During a phase, every state accumulates cost $>= 1$. So OPT either moves (cost $>= 1$) or sits in a state for the whole phase (cost $>= 1$).

  *RAND-MTS pays $<= 2 H_n$ in expectation per phase.* Each visit to a state costs at most $1$ in tasks (before it dies) plus $1$ to move in. The adversary is oblivious, so it kills states in a fixed order; if $j$ states are still alive, our current one, uniformly random among them, is the one that dies next with probability $1/j$. So
  $
  bb(E)["number of visits"] <= 1 + sum_(j=2)^(n) 1/j = H_n.
  $

  Total: $<= 2 H_n$ per phase, i.e., a ratio of $2 H_n$.
  #align(right, [$qed$])
]

#slide(title: "General Metrics")[
  For a general metric, the idea is to *approximate it by simple metrics*.

  - Every $n$-point metric embeds, in expectation, into a distribution over *hierarchically separated trees* (HSTs) with distortion $O(log n)$ (Bartal; Fakcharoenphol–Rao–Talwar).
  - On an HST, the algorithm is recursive: each internal node runs an uniform-metric-like algorithm over its children.
  - Bartal–Blum–Burch–Tomkins ('97) obtained the first polylog$(n)$-competitive algorithm this way; Bubeck–Cohen–Lee–Lee (2019) obtained $O(log^2 n)$ using mirror descent and entropic regularization.

  Together with the Bubeck–Coester–Rabani lower bound, the randomized competitive ratio of MTS is $Theta(log^2 n)$ in the worst case over metrics.
]

#slide(title: [$k$-Server as a Special Case])[
  #framed(title: "k-Server Problem (Manasse–McGeoch–Sleator '88)")[
  A metric space $M$ and $k$ servers sitting at points. A request is a point $r in M$, and some server must move to $r$. The cost is the total distance travelled.
  ]

  As an MTS:
  - *States:* configurations, i.e., the multisets of $k$ points of $M$.
  - *Distance:* minimum-cost matching between two configurations.
  - *Task for request $r$:* $tau(C) = 0$ if $r in C$, else $oo$.

  But the MTS has $n approx |M|^k$ states, so the generic bounds ($2n - 1$) are exponential in $k$. That's why $k$-server needs *its own* analysis.
]

#slide(title: "Bootstrapping and Combining Online Algorithms")[
  Suppose we have $m$ online algorithms $cal(A)_1, dots, cal(A)_m$ for the same problem (say, a bunch of paging heuristics). We'd like to do as well as the *best one in hindsight*, without knowing which that is.

  Make it an MTS! The *states* are the algorithms: 'follow $cal(A)_i$'. The task cost for state $i$ at time $t$ is what $cal(A)_i$ pays at time $t$, and switching from $i$ to $j$ costs the distance between their current configurations.

  - Deterministically, using WFA: cost $<= O(m) dot min_i "cost"(cal(A)_i)$ (Fiat–Rabani–Ravid; Azar–Broder–Manasse).
  - With randomization: $O(log m)$ (Azar–Broder–Manasse), and in the 'learning-theory' regime, $(1 + epsilon)$ times the best plus additive terms (Blum–Burch).

  The same idea is applied recursively (e.g., over an HST of states) to *bootstrap* algorithms for small subproblems into algorithms for large ones.
]

#slide(title: [Notes: The $k$-Server Conjecture])[
  - *Deterministic conjecture* (Manasse–McGeoch–Sleator '88): there is a $k$-competitive deterministic algorithm on every metric. The lower bound $k$ comes from paging; WFA is $(2k - 1)$-competitive (Koutsoupias–Papadimitriou '95).
  - The conjecture was known for $k = 2$, uniform metrics, lines and trees (DOUBLE COVERAGE / Chrobak–Larmore), circles, metrics with $k + 2$ points, etc.
  - *Very recent (September 2026):* Coester, Koutsoupias and Zbysiński posted a preprint claiming that WFA is $k$-competitive on *every* metric, using an algebraic (determinant) representation of the work function. As a fresh preprint, it's worth following how it fares under peer review.
  - *Randomized conjecture* ($O(log k)$ on every metric): refuted by Bubeck–Coester–Rabani (2023) with an $Omega(log^2 k)$ lower bound on some metrics. Best upper bounds are polylogarithmic in $k$ (Bansal–Buchbinder–Mądry–Naor; Lee).
  - *Other relatives:* generalized $k$-server, $k$-taxi, time-optimal $k$-server...
]

// =====================================================================
//  CONCLUSION
// =====================================================================

#title-slide("Conclusion")

#slide(title: "Summary: Competitive Ratios")[
  #table(
    columns: (auto, auto, auto, auto),
    inset: 8pt,
    align: horizon,
    [*Problem*], [*Deterministic*], [*Randomized*], [*Offline*],
    [List Accessing], [$2$ (MTF, TS), LB $2 - 2/(l+1)$], [between $1.5$ and $1.6$], [NP-hard],
    [Paging], [$k$ (LRU)], [$H_k$ (tight); MARKING $2H_k$], [LFD, easy],
    [MTS], [$2n - 1$ (WFA), tight], [$Theta(log^2 n)$ worst case], [DP, easy],
    [$k$-server], [$k$ (claimed 2026); $<= 2k - 1$ known], [$Omega(log^2 k)$ on some metrics], [min-cost flow],
  )
]

#focus-slide([Thank you! \
Any Questions?])