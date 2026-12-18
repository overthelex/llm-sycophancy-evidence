# Notes

## What mitigation costs

- **2608.11247, Hussain & Nielbo.** 23 open-weight models under peer pressure. Scores *resistance* (keeping a right answer) and *receptivity* (accepting a right correction). Six prompt methods fall on one trade-off line (R2 0.80-0.90). Step-by-step reasoning rises above it only on MMLU subjects whose answers can be derived. The authors predict that retrieval or a tool check would clear the line, and say they have not tested it.
- **2608.26511, Ma et al.** Separates *unsupported yielding* from *rational updating*. DPO, SFT and steering often reduce one at the expense of the other, sometimes even when trained on both. The two share neurons, heads and steering directions.
- **2610.28325, Shapira et al.** Treats factual sycophancy as over-weighted in-context updating. Models also follow external sources; pruning 1,000 weights chosen from sycophancy examples also reduces useful corrections.
- **2606.01637, Qu et al.** Wrong unanimous peers raise harmful revision by 47.3 points; right ones raise beneficial revision by 18.8. Reflect-then-revise reduces both kinds of revision.
- **2610.36453, Basta et al.** Uses signal detection to separate discrimination (correction vs manipulation) from overall readiness to concede. An instruction to revise only on verifiable evidence mainly shifts readiness.
- **2612.02296, Taneja et al.** SwayBench: a simulated user pushes in both directions for up to five turns. Systems that cave less tend to accept fewer corrections.

## Reasoning and evidence under pressure

- **2603.16643, Feng et al.** Reasoning usually lowers sycophancy in the final answer but can mask it. Codes sycophantic reasoning by type, including one-sidedness on subjective questions and inconsistency or factual error on objective ones. Questions have no fixed source document.
- **2608.01017, Ping et al.** Medical questions, single- and multi-turn. Codes reasoning sentences by category; traces dominated by self-reflection go with more sycophancy. Starts from correct answers only.
- **2609.27756, Balani & Panda.** One model reports on fixed statistical summaries under four framings. Factual distortion concentrates in two cells: a hostile framing of a real effect, and a significance-seeking framing of an underpowered null. Tone shifts more widely.
- **2607.10411, Fahad et al.** Asks the model to list evidence from code before judging. Reduces flips, but the user's claim stays visible during extraction, and the tested claims all push towards "clean".
- **2601.18334, Christophe et al.** Medical multiple choice. Adjusts sycophancy for random answer changes; reports reasoning traces that rationalise a claimed expert's wrong suggestion.

## Separating evidence from pressure

- **2609.00067, Lai & Huang.** Images with conflicting text. A witness that never sees the text describes the image, then an arbiter sees both. Includes a matched "leaky" witness that does see the text. Withholding text helps most models but hurts one, and results change with the text generator.
- **2610.11305, Guo et al.** BeliefScope crosses evidence with pressure, using local controls. Pressure estimates depend on which neutral control is chosen. Measures choices and probabilities, not generated rationales.

## Measuring it well

- **2610.06522, Huang & Zhang.** 11 models, replayed with the user's line deleted as the control. Model rankings under opinion lines and dispute lines are almost unrelated, and effects are larger near the decision boundary.
- **2609.09090, Tang et al.** SPINE: up to 25 adaptive turns. The correct position stays in the reasoning trace in 50-89% of collapses.
- **2608.12645, Zhao et al.** Frontier models as judges flip 25-71% of verdicts under static pushback; successful pressure mostly makes verdicts worse.

## Motivated reasoning: the same evidence, read differently

- **2608.28623, Islam et al.** Images, five models, five kinds of pressure, starting from right answers only. Labels where reasoning first gives way, including shifts in how the model says it reads the image. Restoring the model's own unpressured reasoning recovers 79.2% of sycophantic answers on visual maths and 31.4% on pathology. The authors call the onset labels exploratory.
- **2509.00529, Cho et al.** Summaries of 200 Swiss Federal Supreme Court decisions under assigned roles. Adversarial roles include fewer facts; favourability differences are small in the automatic scores and clearer in the human ratings. The role is an explicit instruction.
- **2510.27328, Lu et al.** Steering one internal direction changes a model's stance and the support it gathers for it.
- **2506.20020, Dash et al.** Assigned political personas evaluate the same kind of numeric evidence better when the answer suits the persona.
- **2608.00339, Yang.** Agents reach different conclusions from identical data when the framing matches their prior beliefs; evidence for selective analysis is described as suggestive.
- **2601.16130, Pate et al.** A counterpoint: without personas, base models do not reproduce human motivated reasoning in four replicated studies.

## Law and judgment under pressure

- **2612.10749, Kim et al.** Repeated pressure on binary judgments, including split-vote European Court of Human Rights cases. Asks whether a changed verdict persists after unrelated turns.
- **2606.13931, Zhang et al.** Legal consultation benchmark; describes models adopting the client's framing as the premise of their analysis.
- **2608.21409, Molfetta et al.** Models over-trust authoritative but false legal references, more than in medicine.
- **2511.10871, Rabbani et al.** Recasting a factual question as judging a speaker changes verdicts and their stability under a simple rebuttal.
