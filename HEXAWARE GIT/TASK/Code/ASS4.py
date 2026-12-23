coins = [1, 3, 4]
amount = 6

dp = [amount + 1] * (amount + 1)
dp[0] = 0

for i in range(1, amount + 1):
    for coin in coins:
        if i >= coin:
            dp[i] = min(dp[i], dp[i-coin] + 1)

print(dp[amount])