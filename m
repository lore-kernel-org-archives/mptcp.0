Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176369;
	b=IySzmt7n4Gaptm6ctl7iBKJ1RrjyvslA58HLykAhnvOt9Q2wDX7f/GbqXjMjQOFd0iZd
	 ZjDxCtyOSgD+NIpfVqPy4/XMLyigaKvCGe8wefgspLHFEWWvyL7itgjG2APT4saVqeWxf
	 FuzyLDlGd/D+M12cpfvSLV8SvydRrXKBkw6FPCsVaD9Uv+6C8qq/5uOODjQxzUWUc/GO9
	 ZoSuzPzZSHlPmJy2VrLiCf8zs9XFbYv97phZ4lOKNJS/HH/bBHJ4g13IJjXQ4qf+bmbS8
	 hNFM29TyDvHXp/Z3p1ti3WW6bMl2he3JaT/LJU0fhO89WTT/Q4481FMXx9Uot6KctxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176369;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=R8aRY5J6kLWlSntwp68VoM0KC9uHMi4SsTvZZdXz6/4=;
	b=E5p5AhaDajsomSXwkAzzcpWGlICB1Cyl2mlgrjDCR/VVyIH5vKvr98XojwxY/eUWFQTw
	 kRQrN3nd7bvWpdJpsZSEJ9L2nCImkoTvz9BLUGPSjrNI0ChQQDP239XnkLdrSVAuIcvnS
	 DC22c1SI1IuX0kZgn5zjhbQbNwyoT0K2sz6wwugKgYlgJ+5LgLcLkG+xTf+nCp84LgjBB
	 8ceEaShDiOALoW7ZxvrSnlQQ1My8V/Okz/y4HY7fnGk/lQEtLR7HMOPM74RIYU2EFWmsL
	 DV4wJcgO8dPXPv1OC9J3mDcEyrBB3ijaVyNAszPQ+SUXsSVR/gG/Q6oeNMCQTUOT8Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IWqvSa9J;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD73606A6B7
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 05:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFD73606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IWqvSa9J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798176369; x=1829712369;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=R8aRY5J6kLWlSntwp68VoM0KC9uHMi4SsTvZZdXz6/4=;
  b=IWqvSa9JwfpIJC2M8Oj61GV59lwFylUX/W9yVMBbpzFWrQP2u1EwrGmA
   HQPzzzAuCeQsB2T48BdEJ/Udu74WGG+RKv4yEaAunybqmeCWk9KOIrKEG
   BM/t7dhXX0CKe8PdaHy4jralb28ePVyfoFy00i82SyC0WR/ZH8E1457VJ
   HC+xIG2GFPJinEDBKHXkuraGGXpqGLQiOLXLwvGUKz7473023zcOkFc7u
   SaXeCu1HK4Av0La8oVkcf3OOSj7AiYj4Vw3i08m1IX5W7J7wcxVe0fT+H
   1gVoovBuB77BL9hKmpO2yi7ZnrrDvDdrs82FYTygrYcsYwzOJD/x4juBS
   Q==;
X-CSE-ConnectionGUID: Xvbo3rD3SRe86TslDxoUzg==
X-CSE-MsgGUID: fwf1GXu9QXiyPy7hBB5Uzw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7134011"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7134011"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:26:08 -0800
X-CSE-ConnectionGUID: uLTV+DprS6axAstCGdyxhg==
X-CSE-MsgGUID: uF1Gr1t/RemsBfVQZtJ74Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21324301"
Received: from timelab-spr11.jf.intel.com ([10.166.4.187])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 21:26:08 -0800
From: Christopher S M Hall <christopher.s.hall@intel.com>
Date: Fri, 25 Dec 2026 05:12:33 +0000
Subject: [PATCH RFC net-next 04/10] net: Add clock registry and counter
 conversion for software timestamps
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-auxclock_v3_netnext-v1-4-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
In-Reply-To: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
 John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Jason Xing <kerneljasonxing@gmail.com>, 
 Andrew Lunn <andrew@lunn.ch>, Matthieu Baerts <matttbe@kernel.org>, 
 Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, 
 netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Christopher S M Hall <christopher.s.hall@intel.com>
X-Mailer: b4 0.15.2

Add per-clock snapshot tracking and counter-to-ktime conversion for
CLOCK_REALTIME and CLOCK_AUX0..CLOCK_AUX7 so packets carrying a raw
clocksource counter in skb->swtstamp can be timestamped in a socket's
bound clock.

Each active clock slot maintains two rolling system_time_snapshot
entries refreshed every 125 ms by a delayed work item. Two entries are
needed, because a snapshot older than the captured counter value
cannot be translated with a newer snapshot.  A single entry risks
losing the older snapshot between reception and translation. This
renders a counter value captured within the last 125 ms unuseable.
Acquiring an existing clock reference (swtstamp_get_clockid()) and
releasing one (swtstamp_del_clockid()) are lock-free and safe from
softirq and RCU socket destruction contexts. Enabling the first user
of a clock takes an initial snapshot via ktime_get_snapshot_id(),
turns on swtstamp_needed_key before publishing the user count and
scheduling the periodic worker. To avoid static key patching churn
under rapid socket creation and teardown, the worker disables
swtstamp_needed_key only after two consecutive idle periods with no
active clock users.

On RX enqueue to a socket: counter value resolution
(_swtstamp_resolve()), swtstamp_skb_time() reconstructs the 64-bit
counter value accounting for any 60-bit wrap and converts it into
sk->sk_swtstamp_clockid via get_device_system_crosststamp(); The
conversion falls back to the slot's historical snapshots when the
packet arrived before the current timekeeping interval.

Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
---
 include/net/sock.h |  41 +++++++++
 net/core/dev.c     | 241 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 net/core/sock.c    |   1 +
 3 files changed, 283 insertions(+)

diff --git a/include/net/sock.h b/include/net/sock.h
index cf1aa5750cb6..becd703def35 100644
--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -323,6 +323,8 @@ struct sk_filter;
   *			   set this to false.
   *	@sk_bind_phc: SO_TIMESTAMPING bind PHC index of PTP virtual clock
   *	              for timestamping
+  *	@sk_swtstamp_clockid: SO_TIMESTAMPING clock ID for bound software
+  *	                      timestamps
   *	@sk_tskey: counter to disambiguate concurrent tstamp requests
   *	@sk_tx_queue_mapping_jiffies: time in jiffies of last @sk_tx_queue_mapping refresh.
   *	@sk_zckey: counter to order MSG_ZEROCOPY notifications
@@ -471,6 +473,7 @@ struct sock {
 #if IS_ENABLED(CONFIG_INET_PSP)
 	struct psp_assoc __rcu	*psp_assoc;
 #endif
+	clockid_t		sk_swtstamp_clockid;
 	__cacheline_group_end(sock_read_rxtx);
 
 	__cacheline_group_begin(sock_write_rxtx);
@@ -1028,6 +1031,7 @@ enum sock_flags {
 	SOCK_RCVMARK, /* Receive SO_MARK  ancillary data with packet */
 	SOCK_RCVPRIORITY, /* Receive SO_PRIORITY ancillary data with packet */
 	SOCK_TIMESTAMPING_ANY, /* Copy of sk_tsflags & TSFLAGS_ANY */
+	SOCK_SWTSTAMP_RX, /* Socket holds a reference to sk_swtstamp_clockid */
 };
 
 #define SK_FLAGS_TIMESTAMP ((1UL << SOCK_TIMESTAMP) | (1UL << SOCK_TIMESTAMPING_RX_SOFTWARE))
@@ -1067,6 +1071,12 @@ static inline bool sock_flag(const struct sock *sk, enum sock_flags flag)
 	return test_bit(flag, &sk->sk_flags);
 }
 
+/* Receive timestamps of @sk are converted into sk_swtstamp_clockid. */
+static inline bool sk_rx_clockid_bound(const struct sock *sk)
+{
+	return sock_flag(sk, SOCK_SWTSTAMP_RX);
+}
+
 #ifdef CONFIG_NET
 DECLARE_STATIC_KEY_FALSE(memalloc_socks_key);
 static inline int sk_memalloc_socks(void)
@@ -3184,6 +3194,37 @@ void sock_set_timestamp(struct sock *sk, int optname, bool valbool);
 int sock_set_timestamping(struct sock *sk, int optname,
 			  struct so_timestamping timestamping);
 
+bool swtstamp_clockid_valid(clockid_t clockid);
+int swtstamp_add_clockid(clockid_t clockid);
+bool swtstamp_get_clockid(clockid_t clockid);
+void swtstamp_del_clockid(clockid_t clockid);
+bool swtstamp_skb_time(const struct sk_buff *skb, struct sock *sk,
+		       ktime_t *kt);
+void _swtstamp_resolve(struct sk_buff *skb, struct sock *sk);
+
+static inline bool swtstamp_clock_now(clockid_t clockid, ktime_t *kt)
+{
+	if (clockid == CLOCK_REALTIME) {
+		*kt = ktime_get_real();
+		return true;
+	}
+
+	return ktime_get_aux(clockid, kt);
+}
+
+/*
+ * Stand-in from the bound clock when the stack synthesizes a missing
+ * CLOCK_REALTIME stamp, unless a captured counter failed to convert.
+ */
+static inline bool swtstamp_fill_now(const struct sk_buff *skb, struct sock *sk,
+				     ktime_t *kt)
+{
+	if (skb->swtstamp.cs_id && sk_rx_clockid_bound(sk))
+		return false;
+
+	return swtstamp_clock_now(READ_ONCE(sk->sk_swtstamp_clockid), kt);
+}
+
 #if defined(CONFIG_CGROUP_BPF)
 void bpf_skops_tx_timestamping(struct sock *sk, struct sk_buff *skb, int op);
 #else
diff --git a/net/core/dev.c b/net/core/dev.c
index 696fbb8ee620..7ceee93d5954 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -2505,6 +2505,247 @@ static inline void net_timestamp_set(struct sk_buff *skb)
 DEFINE_STATIC_KEY_FALSE(swtstamp_needed_key);
 EXPORT_SYMBOL(swtstamp_needed_key);
 
+/* One slot for CLOCK_REALTIME followed by one for each AUX clock. */
+#define SWTSTAMP_SLOTS		(MAX_AUX_CLOCKS + 1)
+#define SWTSTAMP_UPDATE_MS	125
+/* +1: a timer can fire up to a jiffy before its nominal delay. */
+#define SWTSTAMP_PERIOD		(msecs_to_jiffies(SWTSTAMP_UPDATE_MS) + 1)
+/* Consecutive runs without users before the key is disabled. */
+#define SWTSTAMP_IDLE_RUNS	2
+
+struct swtstamp_slot {
+	atomic_t			users;
+	spinlock_t			lock;	/* protects snap[] */
+	/* snap[0] is the newest, snap[1] the one before it. */
+	struct system_time_snapshot	snap[2];
+};
+
+static struct swtstamp_slot swtstamp_slots[SWTSTAMP_SLOTS] = {
+	[0 ... SWTSTAMP_SLOTS - 1] = {
+		.lock = __SPIN_LOCK_UNLOCKED(swtstamp_slots),
+	},
+};
+
+static DEFINE_MUTEX(swtstamp_lock);	/* key state, idle count and slot restarts */
+static unsigned int swtstamp_idle_runs;
+
+static void swtstamp_update(struct work_struct *work);
+static DECLARE_DELAYED_WORK(swtstamp_work, swtstamp_update);
+
+static struct swtstamp_slot *swtstamp_find_slot(clockid_t clockid)
+{
+	switch (clockid) {
+	case CLOCK_REALTIME:
+		return &swtstamp_slots[0];
+	case CLOCK_AUX ... CLOCK_AUX_LAST:
+		return &swtstamp_slots[1 + clockid - CLOCK_AUX];
+	default:
+		return NULL;
+	}
+}
+
+bool swtstamp_clockid_valid(clockid_t clockid)
+{
+	return swtstamp_find_slot(clockid);
+}
+EXPORT_SYMBOL_GPL(swtstamp_clockid_valid);
+
+static int swtstamp_snapshot(struct swtstamp_slot *slot, clockid_t clockid,
+			     bool restart)
+{
+	struct system_time_snapshot snap;
+	unsigned long flags;
+
+	ktime_get_snapshot_id(clockid, &snap);
+
+	spin_lock_irqsave(&slot->lock, flags);
+	if (snap.valid) {
+		slot->snap[1] = restart ? (struct system_time_snapshot){} :
+					  slot->snap[0];
+		slot->snap[0] = snap;
+	} else {
+		slot->snap[0].valid = false;
+		slot->snap[1].valid = false;
+	}
+	spin_unlock_irqrestore(&slot->lock, flags);
+
+	if (!snap.valid)
+		return -ENODEV;
+
+	return snap.cs_id == CSID_GENERIC ? -EOPNOTSUPP : 0;
+}
+
+bool swtstamp_get_clockid(clockid_t clockid)
+{
+	struct swtstamp_slot *slot = swtstamp_find_slot(clockid);
+
+	/* Lock free and softirq safe; only succeeds while another user exists. */
+	return slot && atomic_inc_not_zero(&slot->users);
+}
+EXPORT_SYMBOL_GPL(swtstamp_get_clockid);
+
+int swtstamp_add_clockid(clockid_t clockid)
+{
+	struct swtstamp_slot *slot = swtstamp_find_slot(clockid);
+	int err;
+
+	if (!slot)
+		return -EINVAL;
+
+	/* The key is on and the work is armed while the clock has users. */
+	if (atomic_inc_not_zero(&slot->users))
+		return 0;
+
+	mutex_lock(&swtstamp_lock);
+
+	if (!atomic_read(&slot->users)) {
+		err = swtstamp_snapshot(slot, clockid, true);
+		if (err) {
+			mutex_unlock(&swtstamp_lock);
+			return err;
+		}
+	}
+
+	/* Enable before the count is visible to the lock free path. */
+	if (!static_key_enabled(&swtstamp_needed_key.key))
+		static_branch_enable(&swtstamp_needed_key);
+	atomic_inc(&slot->users);
+	swtstamp_idle_runs = 0;
+	/* A no-op while pending, so the work runs at most once per period. */
+	schedule_delayed_work(&swtstamp_work, SWTSTAMP_PERIOD);
+
+	mutex_unlock(&swtstamp_lock);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(swtstamp_add_clockid);
+
+void swtstamp_del_clockid(clockid_t clockid)
+{
+	struct swtstamp_slot *slot = swtstamp_find_slot(clockid);
+
+	/* The work notices the last user is gone; teardown never touches the key. */
+	WARN_ON_ONCE(!slot || atomic_dec_if_positive(&slot->users) < 0);
+}
+EXPORT_SYMBOL_GPL(swtstamp_del_clockid);
+
+static void swtstamp_update(struct work_struct *work)
+{
+	bool busy = false;
+	int i;
+
+	mutex_lock(&swtstamp_lock);
+
+	for (i = 0; i < SWTSTAMP_SLOTS; i++) {
+		struct swtstamp_slot *slot = &swtstamp_slots[i];
+
+		if (!atomic_read(&slot->users))
+			continue;
+
+		busy = true;
+		swtstamp_snapshot(slot, i ? CLOCK_AUX + i - 1 : CLOCK_REALTIME,
+				  false);
+	}
+
+	if (busy) {
+		swtstamp_idle_runs = 0;
+	} else if (++swtstamp_idle_runs >= SWTSTAMP_IDLE_RUNS) {
+		static_branch_disable(&swtstamp_needed_key);
+		swtstamp_idle_runs = 0;
+		mutex_unlock(&swtstamp_lock);
+		return;
+	}
+
+	mutex_unlock(&swtstamp_lock);
+
+	schedule_delayed_work(&swtstamp_work, SWTSTAMP_PERIOD);
+}
+
+static int swtstamp_get_time_fn(ktime_t *device_time,
+				struct system_counterval_t *system_counterval,
+				void *ctx)
+{
+	struct system_counterval_t *counterval = ctx;
+
+	*system_counterval = *counterval;
+
+	return 0;
+}
+
+/* Add back the counter bits above the ones stored in the skb. */
+static u64 swtstamp_cycles(u64 stamp)
+{
+	const u64 mask = GENMASK_ULL(SWTSTAMP_CYCLES_BITS - 1, 0);
+	struct system_counterval_t now;
+	u64 high;
+
+	ktime_get_system_counterval(&now);
+	high = now.cycles & ~mask;
+	/* The stamp is older than now, so smaller low bits mean they wrapped. */
+	if (high && (now.cycles & mask) < stamp)
+		high -= BIT_ULL(SWTSTAMP_CYCLES_BITS);
+
+	return high | stamp;
+}
+
+bool swtstamp_skb_time(const struct sk_buff *skb, struct sock *sk, ktime_t *kt)
+{
+	clockid_t clockid = READ_ONCE(sk->sk_swtstamp_clockid);
+	struct system_device_crosststamp xtstamp = {};
+	struct system_time_snapshot history[2];
+	struct system_counterval_t counterval;
+	struct swtstamp_slot *slot;
+	unsigned long flags;
+	int err, i;
+
+	slot = swtstamp_find_slot(clockid);
+	if (!sk_rx_clockid_bound(sk) || !slot || !skb->swtstamp.cs_id)
+		return false;
+
+	xtstamp.clock_id = clockid;
+	counterval.cycles = swtstamp_cycles(skb->swtstamp.cycles);
+	counterval.cs_id = skb->swtstamp.cs_id;
+	counterval.use_nsecs = false;
+
+	err = get_device_system_crosststamp(swtstamp_get_time_fn, &counterval,
+					    NULL, &xtstamp);
+	if (err == -EINVAL) {
+		/* The stamp is older than the current timekeeping interval. */
+		spin_lock_irqsave(&slot->lock, flags);
+		memcpy(history, slot->snap, sizeof(history));
+		spin_unlock_irqrestore(&slot->lock, flags);
+
+		for (i = 0; err == -EINVAL && i < ARRAY_SIZE(history); i++) {
+			if (!history[i].valid)
+				continue;
+			err = get_device_system_crosststamp(swtstamp_get_time_fn,
+							    &counterval,
+							    &history[i],
+							    &xtstamp);
+		}
+	}
+	if (err)
+		return false;
+
+	*kt = xtstamp.sys_systime;
+
+	return true;
+}
+EXPORT_SYMBOL_GPL(swtstamp_skb_time);
+
+void _swtstamp_resolve(struct sk_buff *skb, struct sock *sk)
+{
+	ktime_t kt;
+
+	skb->tstamp = swtstamp_skb_time(skb, sk, &kt) ? kt : 0;
+	/* Not a delivery time; the clock is sk->sk_swtstamp_clockid. */
+	skb->tstamp_type = SKB_CLOCK_REALTIME;
+	/* Nothing was taken for this socket, so a stamp may be filled in later. */
+	if (!sk_rx_clockid_bound(sk))
+		skb->swtstamp = (struct skb_swtstamp){};
+}
+EXPORT_SYMBOL_GPL(_swtstamp_resolve);
+
 bool is_skb_forwardable(const struct net_device *dev, const struct sk_buff *skb)
 {
 	return __is_skb_forwardable(dev, skb, true);
diff --git a/net/core/sock.c b/net/core/sock.c
index 3dbb240db536..810345ebb359 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -4674,6 +4674,7 @@ static int __init sock_struct_check(void)
 #ifdef CONFIG_MEMCG
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_rxtx, sk_memcg);
 #endif
+	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_rxtx, sk_swtstamp_clockid);
 
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_write_rxtx, sk_lock);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_write_rxtx, sk_reserved_mem);

-- 
2.34.1

