#Greedy algorithm to get max number of coins
coins = [5, 10, 1]
coins.sort(reverse = True)
amount = 28
for coin in coins:
    count = amount//coin
    amount = amount%10
    print(coin,":", count)