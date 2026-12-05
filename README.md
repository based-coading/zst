# ZST — Zak Standard Time

> "Maybe 30 min" — Zak, at the grocery store, buying hella snacks and ice cream
>
> "30 zst. It's over" — an outside observer

A formally verified model of Zak Standard Time, machine-checked in Lean 4.

Zak asked to see the conversion formula. Here it is:

```
t_real = 2 × t_ZST
```

## Motivation

We always want to play video games. Zak is always late. For years this was
treated as a scheduling problem. It is a physics problem.

With ZST, the lobby can finally be planned: take whatever Zak says, double it,
and queue a match in the meantime. You will finish it. You may finish two.

## Project status

| Claim | Status |
| --- | --- |
| Lines of Lean | 60M (projected), 44 (actual) |
| Formula decrypted | Yes |
| Zak can derive it himself | No, see relativity section |
| Universe | Intact (`universe_intact`) |
| Uses of `sorry` in the proofs | 0 |
| Uses of "Sorry" in the group chat | 1 |

## Results

| Theorem | In plain English |
| --- | --- |
| `its_over` | "Maybe 30 min" is one hour. |
| `zak_never_early` | He is never early. Not once. Not for any natural number. |
| `only_on_time_when_zero` | The only estimate Zak gets right is "now". |
| `lateness_unbounded` | For any delay you can imagine, there is a quote that beats it. |
| `no_dilation_in_zak_frame` | From where Zak is standing, everything is fine. |
| `observers_measure_2x` | Everyone else measures exactly 2x. |
| `extra_wait_is_the_whole_quote` | The time you wait *after* the quote runs out is the quote again. |
| `universe_intact` | No quote has ever resolved early, so reality still holds. |

## Why Zak can't see it

ZST is defined relative to Zak. In his own frame there is no dilation at all:
30 minutes feels like 30 minutes. Only outside observers measure the 2x factor.
This is why he keeps asking for the formula, and also why he will dispute it.

## Known limitations

- The model has one data point. It was a very convincing data point.
- "rn = -30 min ZST" requires negative quotes, which `Nat` does not have.
  Extending ZST to the integers is future work and may be unsafe.
- Live location data makes the theory testable. It also makes it unnecessary.

## Verify it yourself

```
lean ZST.lean
```

No output means every theorem holds. CI runs this on each push.

## Contributing

Do not break ZST or the universe will collapse. CI will tell you before the
universe does.
