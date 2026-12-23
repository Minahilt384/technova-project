# Module 5: Login Log Investigation (TechNova Secure Solutions)
import pandas as pd
import matplotlib.pyplot as plt

# 1. Load the data
df = pd.read_csv('auth_log.csv')
print(df.head(5))
print('Number of records:', len(df))

# 2. Successful vs failed attempts
print(df['result'].value_counts())

# 3. Failed attempts per source IP (top 5)
failed = df[df['result'] == 'FAILED']
fail_counts = failed['source_ip'].value_counts()
print(fail_counts.head(5))

# 4. Suspicious IPs
THRESHOLD = 10
suspicious = fail_counts[fail_counts > THRESHOLD]
print('Suspicious IPs:')
print(suspicious)

# 5. Bar chart
top5 = fail_counts.head(5)
top5.plot(kind='bar', color='firebrick')
plt.title('Top 5 Source IPs by Failed Login Attempts')
plt.xlabel('Source IP')
plt.ylabel('Failed attempts')
plt.xticks(rotation=30)
plt.tight_layout()
plt.savefig('top5_failed.png')
plt.show()

# 6. Save results and firewall commands
with open('suspicious_ips.txt', 'w') as f:
    for ip in suspicious.index:
        f.write(ip + '\n')

with open('block_ips.bat', 'w') as f:
    for ip in suspicious.index:
        cmd = f'netsh advfirewall firewall add rule name="Block {ip}" dir=in action=block remoteip={ip}'
        print(cmd)
        f.write(cmd + '\n')

# Extensions
print('Most targeted usernames:')
print(failed['username'].value_counts().head(5))

breakin = df[df['source_ip'].isin(suspicious.index) & (df['result'] == 'SUCCESS')]
print('\nSuspicious IPs that logged in successfully (possible break-in):')
print(breakin)

df['timestamp'] = pd.to_datetime(df['timestamp'])
print('\nBusiest hours:')
print(df['timestamp'].dt.hour.value_counts().head(3))
