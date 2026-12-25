Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176371;
	b=UCylEKvlCzYHhynM5R7G6rHSkdZWJ59ekSPDL0NLjY7kK9NVEsx4hw6uDcKW9IlkfFBG
	 07+TZKVfGbd9szeYWxVds0kH9o4+OQ8KqCqEFfcmGyboZ72wjXizPRvt5oVI68x4udyfm
	 Ew2TeTxORHXhEXPUSfJK1R+pDdYPowjntfTHLHGrI0v1iVgE8wuyarEVmV3horzLcsSJa
	 lkctfawjPvsErlQDPAlk8TCcoPzua/GXKXDJNnnJfBeppz5tRUhSpIydT4GN2te0DEQkV
	 BtjaS0Uj90E4eJO2X1EK30PQxIBF4dWxjFIkx9Oz/BlzmrBIuw8/NqbPmww6gUsTq5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176371;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=SCNt6xdFgarTfRpX5R1NePVHIhV86yZdHNVistU+RZw=;
	b=hbwf1RVHDsGAmtA+Dkeh8Ncr+iSF0Xb0KNneIGGsEdQxoG/xups4gzb4/p02auAfNBba
	 s1aV+IIzeR9miXavEBYHmlVKU5yhYUHv/p+fRXkui1KbbZGSmux2OP9mXL04pnnzThtFN
	 ihBCZtp5T4fLZUFIM3Kwq8qZnEhakD0yiWPj/DaJ9dCs0XTOCAmm2bJD3fpFWidBJU1Nn
	 2cBnchyFhpMW1l1iwRtDqh5pE8h4dpzPP18wcpWg/PFoNF6QAUmGt3TObvJ7mSE811kbC
	 MSqTXbnFRuZPoMhiL1Mwhy2PPkc6uKX5fIIsmh3oQpW4wTg9UOgXUE87zNpD9Hg64jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V70th938;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E1F60A2639
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 05:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E1F60A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V70th938
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798176371; x=1829712371;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=SCNt6xdFgarTfRpX5R1NePVHIhV86yZdHNVistU+RZw=;
  b=V70th938W3ZN+gGc2aXiQV1LTepZ/EVkAvR/sC8HcC0VZlRNnGikz6o7
   SbGFeTUJJvgVi7JG3zNuZPXzkAbClyPUT/+vQbjpid4DYwjhpzL0Jv1LQ
   p63sQx8rH5CrP2I7w5EW3IVwN1TpD89IvpPYUkQAMPFklhWC08DwGE6UC
   +6s6M4D4TulBUHDbxQL114O0ccmVSLawS5vqRRa6+m3RB5OJZBRThuSxO
   +sNBb1eAFJOh1Ac4cY47TqBFWcsxOGgqbF+iF/IgZAwPA15DbjEuKshW+
   H8qQub3tzSWZyjulnSm7g1iG48v1mniERIKt4IzWZywhXHYxnAE5ui2ae
   Q==;
X-CSE-ConnectionGUID: BjLfBwHJRpCiiRycGA0LvA==
X-CSE-MsgGUID: qZUcwYBLT7KJS0iJ2BrQug==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7134033"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7134033"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:26:10 -0800
X-CSE-ConnectionGUID: Xy6VoanSSOu/1hPLDh7yiA==
X-CSE-MsgGUID: +jwvvVM0TImOdeJjV4vhSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21324311"
Received: from timelab-spr11.jf.intel.com ([10.166.4.187])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 21:26:09 -0800
From: Christopher S M Hall <christopher.s.hall@intel.com>
Date: Fri, 25 Dec 2026 05:12:35 +0000
Subject: [PATCH RFC net-next 06/10] net: Add SOF_TIMESTAMPING_BIND_CLOCKID
 socket option and TX support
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
Message-Id: <20261225-auxclock_v3_netnext-v1-6-c90526c21bd4@intel.com>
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

Introduce SOF_TIMESTAMPING_BIND_CLOCKID and struct
so_timestamping_clockid so applications can bind a socket's software
timestamps to CLOCK_REALTIME or an auxiliary clock (CLOCK_AUX0..7) via
SO_TIMESTAMPING.

Validate that SOF_TIMESTAMPING_BIND_CLOCKID is passed with the
extended struct and accompanied by SOF_TIMESTAMPING_RX_SOFTWARE or
SOF_TIMESTAMPING_TX_SOFTWARE. Share option parsing across
sk_setsockopt() and MPTCP via sockopt_parse_so_timestamping(), and
return bind_clockid from getsockopt(SO_TIMESTAMPING) when the flag is
set and the caller's buffer is large enough.

Manage clock ID binding across SO_TIMESTAMPING, SO_TIMESTAMP[NS],
SIOCGSTAMP[NS] ioctls.  Add clock ID awareness to sk_clone() and
__sk_destruct(). Bound sockets are independent from
netstamp_needed_key. Bound sockets never report timestamps from
another clock: transmit software timestamps read the bound clock in
__skb_tstamp_tx(), missing-timestamp fallbacks use
swtstamp_fill_now(), and failed counter conversions report no
timestamp.

Add discovery of clock ID binding via ethtool.

sock_bind_clockid_capable() returns false until protocol receive paths
are wired up in subsequent patches.

Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
---
 include/net/sock.h              |  35 ++++++--
 include/uapi/linux/net_tstamp.h |  19 ++++-
 net/core/skbuff.c               |  16 +++-
 net/core/sock.c                 | 177 +++++++++++++++++++++++++++++++++-------
 net/ethtool/common.c            |   1 +
 net/mptcp/sockopt.c             |  17 +---
 net/socket.c                    |  12 ++-
 7 files changed, 221 insertions(+), 56 deletions(-)

diff --git a/include/net/sock.h b/include/net/sock.h
index becd703def35..60773a22f23d 100644
--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -2919,6 +2919,19 @@ bool skb_has_tx_timestamp(struct sk_buff *skb, const struct sock *sk);
 int skb_get_tx_timestamp(struct sk_buff *skb, struct sock *sk,
 			 struct timespec64 *ts);
 
+#define SK_DEFAULT_STAMP (-1L * NSEC_PER_SEC)
+
+/* Stamp reported by SIOCGSTAMP: none if conversion into bound clock failed. */
+static inline ktime_t sock_skb_stamp(const struct sock *sk,
+				     const struct sk_buff *skb)
+{
+	if (unlikely(!skb->tstamp && skb->swtstamp.cs_id &&
+		     sk_rx_clockid_bound(sk)))
+		return SK_DEFAULT_STAMP;
+
+	return skb->tstamp;
+}
+
 static inline void
 sock_recv_timestamp(struct msghdr *msg, struct sock *sk, struct sk_buff *skb)
 {
@@ -2938,7 +2951,7 @@ sock_recv_timestamp(struct msghdr *msg, struct sock *sk, struct sk_buff *skb)
 	     (tsflags & SOF_TIMESTAMPING_RAW_HARDWARE)))
 		__sock_recv_timestamp(msg, sk, skb);
 	else
-		sock_write_timestamp(sk, kt);
+		sock_write_timestamp(sk, sock_skb_stamp(sk, skb));
 
 	if (sock_flag(sk, SOCK_WIFI_STATUS) && skb_wifi_acked_valid(skb))
 		__sock_recv_wifi_status(msg, sk, skb);
@@ -2947,7 +2960,6 @@ sock_recv_timestamp(struct msghdr *msg, struct sock *sk, struct sk_buff *skb)
 void __sock_recv_cmsgs(struct msghdr *msg, struct sock *sk,
 		       struct sk_buff *skb);
 
-#define SK_DEFAULT_STAMP (-1L * NSEC_PER_SEC)
 static inline void sock_recv_cmsgs(struct msghdr *msg, struct sock *sk,
 				   struct sk_buff *skb)
 {
@@ -2962,7 +2974,7 @@ static inline void sock_recv_cmsgs(struct msghdr *msg, struct sock *sk,
 	if (READ_ONCE(sk->sk_flags) & FLAGS_RECV_CMSGS)
 		__sock_recv_cmsgs(msg, sk, skb);
 	else if (unlikely(sock_flag(sk, SOCK_TIMESTAMP)))
-		sock_write_timestamp(sk, skb->tstamp);
+		sock_write_timestamp(sk, sock_skb_stamp(sk, skb));
 	else if (unlikely(sock_read_timestamp(sk) == SK_DEFAULT_STAMP))
 		sock_write_timestamp(sk, 0);
 }
@@ -3190,9 +3202,11 @@ static inline bool sk_dev_equal_l3scope(struct sock *sk, int dif)
 void sock_def_readable(struct sock *sk);
 
 int sock_bindtoindex(struct sock *sk, int ifindex, bool lock_sk);
-void sock_set_timestamp(struct sock *sk, int optname, bool valbool);
+int sock_set_timestamp(struct sock *sk, int optname, bool valbool);
 int sock_set_timestamping(struct sock *sk, int optname,
-			  struct so_timestamping timestamping);
+			  struct so_timestamping_clockid timestamping);
+int sockopt_parse_so_timestamping(unsigned int optlen, sockptr_t optval,
+				  struct so_timestamping_clockid *timestamping);
 
 bool swtstamp_clockid_valid(clockid_t clockid);
 int swtstamp_add_clockid(clockid_t clockid);
@@ -3202,6 +3216,17 @@ bool swtstamp_skb_time(const struct sk_buff *skb, struct sock *sk,
 		       ktime_t *kt);
 void _swtstamp_resolve(struct sk_buff *skb, struct sock *sk);
 
+/*
+ * @skb must not be shared; bound sockets never report another clock,
+ * TX-only ones included.
+ */
+static __always_inline void swtstamp_resolve(struct sk_buff *skb,
+					     struct sock *sk)
+{
+	if (unlikely(READ_ONCE(sk->sk_tsflags) & SOF_TIMESTAMPING_BIND_CLOCKID))
+		_swtstamp_resolve(skb, sk);
+}
+
 static inline bool swtstamp_clock_now(clockid_t clockid, ktime_t *kt)
 {
 	if (clockid == CLOCK_REALTIME) {
diff --git a/include/uapi/linux/net_tstamp.h b/include/uapi/linux/net_tstamp.h
index a93e6ea37fb3..d51cea679b1d 100644
--- a/include/uapi/linux/net_tstamp.h
+++ b/include/uapi/linux/net_tstamp.h
@@ -45,8 +45,9 @@ enum {
 	SOF_TIMESTAMPING_OPT_ID_TCP = (1 << 16),
 	SOF_TIMESTAMPING_OPT_RX_FILTER = (1 << 17),
 	SOF_TIMESTAMPING_TX_COMPLETION = (1 << 18),
+	SOF_TIMESTAMPING_BIND_CLOCKID = (1 << 19),
 
-	SOF_TIMESTAMPING_LAST = SOF_TIMESTAMPING_TX_COMPLETION,
+	SOF_TIMESTAMPING_LAST = SOF_TIMESTAMPING_BIND_CLOCKID,
 	SOF_TIMESTAMPING_MASK = (SOF_TIMESTAMPING_LAST - 1) |
 				 SOF_TIMESTAMPING_LAST
 };
@@ -74,6 +75,22 @@ struct so_timestamping {
 	int bind_phc;
 };
 
+/**
+ * struct so_timestamping_clockid - SO_TIMESTAMPING parameter with a clock ID
+ *
+ * @flags:		SO_TIMESTAMPING flags
+ * @bind_phc:		Index of PTP virtual clock bound to sock. This is
+ *			available if flag SOF_TIMESTAMPING_BIND_PHC is set.
+ * @bind_clockid:	Clock ID that software timestamps are reported in,
+ *			CLOCK_REALTIME or CLOCK_AUX0 to CLOCK_AUX7. This is
+ *			available if flag SOF_TIMESTAMPING_BIND_CLOCKID is set.
+ */
+struct so_timestamping_clockid {
+	int flags;
+	int bind_phc;
+	__kernel_clockid_t bind_clockid;
+};
+
 /**
  * struct hwtstamp_config - %SIOCGHWTSTAMP and %SIOCSHWTSTAMP parameter
  *
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5be0a1da78e7..ea623d70cfd3 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6165,8 +6165,9 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb,
 		     struct skb_shared_hwtstamps *hwtstamps,
 		     struct sock *sk, int tstype)
 {
+	bool tsonly, bound, opt_stats = false;
+	ktime_t bound_kt = 0;
 	struct sk_buff *skb;
-	bool tsonly, opt_stats = false;
 	u32 tsflags;
 
 	if (!sk)
@@ -6188,6 +6189,11 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb,
 	if (!skb_may_tx_timestamp(sk, tsonly))
 		return;
 
+	bound = !hwtstamps && (tsflags & SOF_TIMESTAMPING_BIND_CLOCKID);
+	if (bound &&
+	    !swtstamp_clock_now(READ_ONCE(sk->sk_swtstamp_clockid), &bound_kt))
+		return;
+
 	if (tsonly) {
 #ifdef CONFIG_INET
 		if ((tsflags & SOF_TIMESTAMPING_OPT_STATS) &&
@@ -6215,10 +6221,14 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb,
 		skb_shinfo(skb)->tskey = skb_shinfo(orig_skb)->tskey;
 	}
 
-	if (hwtstamps)
+	if (hwtstamps) {
 		*skb_hwtstamps(skb) = *hwtstamps;
-	else
+	} else if (bound) {
+		skb->tstamp = bound_kt;
+		skb->tstamp_type = SKB_CLOCK_REALTIME;
+	} else {
 		__net_timestamp(skb);
+	}
 
 	__skb_complete_tx_timestamp(skb, sk, tstype, opt_stats);
 }
diff --git a/net/core/sock.c b/net/core/sock.c
index 8136b4921a85..da22af4d4742 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -477,10 +477,12 @@ static bool sock_needs_netstamp(const struct sock *sk)
 	}
 }
 
+/* Bound sockets replace skb->tstamp with a stamp in their own clock. */
 static bool sock_wants_netstamp(const struct sock *sk)
 {
 	return sock_needs_netstamp(sk) &&
-	       (sk->sk_flags & SK_FLAGS_TIMESTAMP);
+	       (sk->sk_flags & SK_FLAGS_TIMESTAMP) &&
+	       !(sk->sk_tsflags & SOF_TIMESTAMPING_BIND_CLOCKID);
 }
 
 static void sock_update_netstamp(const struct sock *sk, bool had)
@@ -816,32 +818,58 @@ void sock_set_sndtimeo(struct sock *sk, s64 secs)
 }
 EXPORT_SYMBOL(sock_set_sndtimeo);
 
-static void __sock_set_timestamps(struct sock *sk, bool val, bool new, bool ns)
+/*
+ * SO_TIMESTAMP[NS] and SIOCGSTAMP[NS] request receive timestamps, using
+ * the bound clock when SOF_TIMESTAMPING_BIND_CLOCKID is set.
+ */
+static int sock_swtstamp_rx_get(struct sock *sk)
 {
+	int err;
+
+	if (!(sk->sk_tsflags & SOF_TIMESTAMPING_BIND_CLOCKID) ||
+	    sock_flag(sk, SOCK_SWTSTAMP_RX))
+		return 0;
+
+	err = swtstamp_add_clockid(sk->sk_swtstamp_clockid);
+	if (!err)
+		sock_set_flag(sk, SOCK_SWTSTAMP_RX);
+
+	return err;
+}
+
+static int __sock_set_timestamps(struct sock *sk, bool val, bool new, bool ns)
+{
+	if (val) {
+		int err = sock_swtstamp_rx_get(sk);
+
+		if (err)
+			return err;
+	}
+
 	sock_valbool_flag(sk, SOCK_RCVTSTAMP, val);
 	sock_valbool_flag(sk, SOCK_RCVTSTAMPNS, val && ns);
-	if (val)  {
+	if (val) {
 		sock_valbool_flag(sk, SOCK_TSTAMP_NEW, new);
 		sock_enable_timestamp(sk, SOCK_TIMESTAMP);
 	}
+
+	return 0;
 }
 
-void sock_set_timestamp(struct sock *sk, int optname, bool valbool)
+int sock_set_timestamp(struct sock *sk, int optname, bool valbool)
 {
 	switch (optname) {
 	case SO_TIMESTAMP_OLD:
-		__sock_set_timestamps(sk, valbool, false, false);
-		break;
+		return __sock_set_timestamps(sk, valbool, false, false);
 	case SO_TIMESTAMP_NEW:
-		__sock_set_timestamps(sk, valbool, true, false);
-		break;
+		return __sock_set_timestamps(sk, valbool, true, false);
 	case SO_TIMESTAMPNS_OLD:
-		__sock_set_timestamps(sk, valbool, false, true);
-		break;
+		return __sock_set_timestamps(sk, valbool, false, true);
 	case SO_TIMESTAMPNS_NEW:
-		__sock_set_timestamps(sk, valbool, true, true);
-		break;
+		return __sock_set_timestamps(sk, valbool, true, true);
 	}
+
+	return 0;
 }
 
 static int sock_timestamping_bind_phc(struct sock *sk, int phc_index)
@@ -881,11 +909,23 @@ static int sock_timestamping_bind_phc(struct sock *sk, int phc_index)
 	return 0;
 }
 
+static bool sock_bind_clockid_capable(const struct sock *sk)
+{
+	switch (sk->sk_family) {
+	default:
+		return false;
+	}
+}
+
 int sock_set_timestamping(struct sock *sk, int optname,
-			  struct so_timestamping timestamping)
+			  struct so_timestamping_clockid timestamping)
 {
+	clockid_t clockid_old = READ_ONCE(sk->sk_swtstamp_clockid);
+	clockid_t clockid = timestamping.bind_clockid;
 	bool netstamp_old = sock_wants_netstamp(sk);
+	bool rx_old = sk_rx_clockid_bound(sk);
 	int val = timestamping.flags;
+	bool rx_new, added = false;
 	int ret;
 
 	if (val & ~SOF_TIMESTAMPING_MASK)
@@ -895,6 +935,16 @@ int sock_set_timestamping(struct sock *sk, int optname,
 	    !(val & SOF_TIMESTAMPING_OPT_ID))
 		return -EINVAL;
 
+	if (val & SOF_TIMESTAMPING_BIND_CLOCKID) {
+		if (!(val & (SOF_TIMESTAMPING_RX_SOFTWARE |
+			     SOF_TIMESTAMPING_TX_SOFTWARE)) ||
+		    !swtstamp_clockid_valid(clockid))
+			return -EINVAL;
+
+		if (!sock_bind_clockid_capable(sk))
+			return -EOPNOTSUPP;
+	}
+
 	if (val & SOF_TIMESTAMPING_OPT_ID &&
 	    !(sk->sk_tsflags & SOF_TIMESTAMPING_OPT_ID)) {
 		if (sk_is_tcp(sk)) {
@@ -914,18 +964,38 @@ int sock_set_timestamping(struct sock *sk, int optname,
 	    !(val & SOF_TIMESTAMPING_OPT_TSONLY))
 		return -EINVAL;
 
+	rx_new = val & SOF_TIMESTAMPING_BIND_CLOCKID &&
+		 (val & SOF_TIMESTAMPING_RX_SOFTWARE ||
+		  sock_flag(sk, SOCK_TIMESTAMP));
+	if (rx_new && (!rx_old || clockid != clockid_old)) {
+		ret = swtstamp_add_clockid(clockid);
+		if (ret)
+			return ret;
+		added = true;
+	}
+
 	if (val & SOF_TIMESTAMPING_BIND_PHC) {
 		ret = sock_timestamping_bind_phc(sk, timestamping.bind_phc);
-		if (ret)
+		if (ret) {
+			if (added)
+				swtstamp_del_clockid(clockid);
 			return ret;
+		}
 	}
 
+	if (val & SOF_TIMESTAMPING_BIND_CLOCKID)
+		WRITE_ONCE(sk->sk_swtstamp_clockid, clockid);
 	WRITE_ONCE(sk->sk_tsflags, val);
+	sock_valbool_flag(sk, SOCK_SWTSTAMP_RX, rx_new);
 	sock_valbool_flag(sk, SOCK_TSTAMP_NEW, optname == SO_TIMESTAMPING_NEW);
 	sock_valbool_flag(sk, SOCK_TIMESTAMPING_ANY, !!(val & TSFLAGS_ANY));
 
+	if (rx_old && (!rx_new || clockid != clockid_old))
+		swtstamp_del_clockid(clockid_old);
+
 	sock_valbool_flag(sk, SOCK_TIMESTAMPING_RX_SOFTWARE,
-			  val & SOF_TIMESTAMPING_RX_SOFTWARE);
+			  val & SOF_TIMESTAMPING_RX_SOFTWARE &&
+			  !(val & SOF_TIMESTAMPING_BIND_CLOCKID));
 	sock_update_netstamp(sk, netstamp_old);
 
 	return 0;
@@ -1177,6 +1247,34 @@ static int sockopt_validate_clockid(__kernel_clockid_t value)
 	return -EINVAL;
 }
 
+int sockopt_parse_so_timestamping(unsigned int optlen, sockptr_t optval,
+				  struct so_timestamping_clockid *timestamping)
+{
+	size_t len;
+
+	memset(timestamping, 0, sizeof(*timestamping));
+
+	if (optlen < sizeof(timestamping->flags))
+		return -EINVAL;
+
+	/* Other lengths are treated as flags only for compatibility. */
+	if (optlen == sizeof(*timestamping))
+		len = sizeof(*timestamping);
+	else if (optlen == sizeof(struct so_timestamping))
+		len = sizeof(struct so_timestamping);
+	else
+		len = sizeof(timestamping->flags);
+
+	if (copy_from_sockptr(timestamping, optval, len))
+		return -EFAULT;
+
+	if (len < sizeof(*timestamping) &&
+	    timestamping->flags & SOF_TIMESTAMPING_BIND_CLOCKID)
+		return -EINVAL;
+
+	return 0;
+}
+
 /*
  *	This is meant for all protocols to use and covers goings on
  *	at the socket level. Everything here is generic.
@@ -1185,7 +1283,7 @@ static int sockopt_validate_clockid(__kernel_clockid_t value)
 int sk_setsockopt(struct sock *sk, int level, int optname,
 		  sockptr_t optval, unsigned int optlen)
 {
-	struct so_timestamping timestamping;
+	struct so_timestamping_clockid timestamping;
 	struct socket *sock = sk->sk_socket;
 	struct sock_txtime sk_txtime;
 	int val;
@@ -1420,21 +1518,15 @@ int sk_setsockopt(struct sock *sk, int level, int optname,
 	case SO_TIMESTAMP_NEW:
 	case SO_TIMESTAMPNS_OLD:
 	case SO_TIMESTAMPNS_NEW:
-		sock_set_timestamp(sk, optname, valbool);
+		ret = sock_set_timestamp(sk, optname, valbool);
 		break;
 
 	case SO_TIMESTAMPING_NEW:
 	case SO_TIMESTAMPING_OLD:
-		if (optlen == sizeof(timestamping)) {
-			if (copy_from_sockptr(&timestamping, optval,
-					      sizeof(timestamping))) {
-				ret = -EFAULT;
-				break;
-			}
-		} else {
-			memset(&timestamping, 0, sizeof(timestamping));
-			timestamping.flags = val;
-		}
+		ret = sockopt_parse_so_timestamping(optlen, optval,
+						    &timestamping);
+		if (ret)
+			break;
 		ret = sock_set_timestamping(sk, optname, timestamping);
 		break;
 
@@ -1793,7 +1885,7 @@ int sk_getsockopt(struct sock *sk, int level, int optname,
 		struct __kernel_old_timeval tm;
 		struct  __kernel_sock_timeval stm;
 		struct sock_txtime txtime;
-		struct so_timestamping timestamping;
+		struct so_timestamping_clockid timestamping;
 	} v;
 
 	int lv = sizeof(int);
@@ -1898,7 +1990,7 @@ int sk_getsockopt(struct sock *sk, int level, int optname,
 
 	case SO_TIMESTAMPING_OLD:
 	case SO_TIMESTAMPING_NEW:
-		lv = sizeof(v.timestamping);
+		lv = sizeof(struct so_timestamping);
 		/* For the later-added case SO_TIMESTAMPING_NEW: Be strict about only
 		 * returning the flags when they were set through the same option.
 		 * Don't change the beviour for the old case SO_TIMESTAMPING_OLD.
@@ -1906,6 +1998,11 @@ int sk_getsockopt(struct sock *sk, int level, int optname,
 		if (optname == SO_TIMESTAMPING_OLD || sock_flag(sk, SOCK_TSTAMP_NEW)) {
 			v.timestamping.flags = READ_ONCE(sk->sk_tsflags);
 			v.timestamping.bind_phc = READ_ONCE(sk->sk_bind_phc);
+			if (v.timestamping.flags & SOF_TIMESTAMPING_BIND_CLOCKID) {
+				v.timestamping.bind_clockid =
+					READ_ONCE(sk->sk_swtstamp_clockid);
+				lv = sizeof(v.timestamping);
+			}
 		}
 		break;
 
@@ -2399,6 +2496,9 @@ static void __sk_destruct(struct rcu_head *head)
 
 	sock_disable_timestamp(sk, SK_FLAGS_TIMESTAMP);
 
+	if (sk_rx_clockid_bound(sk))
+		swtstamp_del_clockid(sk->sk_swtstamp_clockid);
+
 #ifdef CONFIG_BPF_SYSCALL
 	bpf_sk_storage_free(sk);
 #endif
@@ -2595,6 +2695,10 @@ struct sock *sk_clone(const struct sock *sk, const gfp_t priority,
 	if (sock_wants_netstamp(newsk))
 		net_enable_timestamp();
 
+	if (sk_rx_clockid_bound(newsk) &&
+	    !swtstamp_get_clockid(newsk->sk_swtstamp_clockid))
+		sock_reset_flag(newsk, SOCK_SWTSTAMP_RX);
+
 	rcu_read_lock();
 	filter = rcu_dereference(sk->sk_filter);
 	if (filter != NULL)
@@ -4022,20 +4126,31 @@ int sock_gettstamp(struct socket *sock, void __user *userstamp,
 {
 	struct sock *sk = sock->sk;
 	struct timespec64 ts;
+	int err = 0;
 
 	/* sk->sk_flags must only be changed under the socket lock,
 	 * because sock_set_flag() uses non atomic operations.
 	 */
 	if (!sock_flag(sk, SOCK_TIMESTAMP)) {
 		lock_sock(sk);
-		sock_enable_timestamp(sk, SOCK_TIMESTAMP);
+		err = sock_swtstamp_rx_get(sk);
+		if (!err)
+			sock_enable_timestamp(sk, SOCK_TIMESTAMP);
 		release_sock(sk);
+		if (err)
+			return err;
 	}
 	ts = ktime_to_timespec64(sock_read_timestamp(sk));
 	if (ts.tv_sec == -1)
 		return -ENOENT;
 	if (ts.tv_sec == 0) {
-		ktime_t kt = ktime_get_real();
+		ktime_t kt;
+
+		if (!(READ_ONCE(sk->sk_tsflags) & SOF_TIMESTAMPING_BIND_CLOCKID))
+			kt = ktime_get_real();
+		else if (!swtstamp_clock_now(READ_ONCE(sk->sk_swtstamp_clockid),
+					     &kt))
+			return -ENOENT;
 		sock_write_timestamp(sk, kt);
 		ts = ktime_to_timespec64(kt);
 	}
diff --git a/net/ethtool/common.c b/net/ethtool/common.c
index eb3a4bc67654..814b5823956b 100644
--- a/net/ethtool/common.c
+++ b/net/ethtool/common.c
@@ -539,6 +539,7 @@ const char sof_timestamping_names[][ETH_GSTRING_LEN] = {
 	[const_ilog2(SOF_TIMESTAMPING_OPT_ID_TCP)]   = "option-id-tcp",
 	[const_ilog2(SOF_TIMESTAMPING_OPT_RX_FILTER)] = "option-rx-filter",
 	[const_ilog2(SOF_TIMESTAMPING_TX_COMPLETION)] = "tx-completion",
+	[const_ilog2(SOF_TIMESTAMPING_BIND_CLOCKID)] = "bind-clockid",
 };
 static_assert(ARRAY_SIZE(sof_timestamping_names) == __SOF_TIMESTAMPING_CNT);
 
diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index fcf6feb2a9eb..af3a2cd005cc 100644
--- a/net/mptcp/sockopt.c
+++ b/net/mptcp/sockopt.c
@@ -213,23 +213,14 @@ static int mptcp_setsockopt_sol_socket_timestamping(struct mptcp_sock *msk,
 						    sockptr_t optval,
 						    unsigned int optlen)
 {
+	struct so_timestamping_clockid timestamping;
 	struct mptcp_subflow_context *subflow;
 	struct sock *sk = (struct sock *)msk;
-	struct so_timestamping timestamping;
 	int ret;
 
-	if (optlen == sizeof(timestamping)) {
-		if (copy_from_sockptr(&timestamping, optval,
-				      sizeof(timestamping)))
-			return -EFAULT;
-	} else if (optlen == sizeof(int)) {
-		memset(&timestamping, 0, sizeof(timestamping));
-
-		if (copy_from_sockptr(&timestamping.flags, optval, sizeof(int)))
-			return -EFAULT;
-	} else {
-		return -EINVAL;
-	}
+	ret = sockopt_parse_so_timestamping(optlen, optval, &timestamping);
+	if (ret)
+		return ret;
 
 	ret = sock_setsockopt(sk->sk_socket, SOL_SOCKET, optname,
 			      KERNEL_SOCKPTR(&timestamping),
diff --git a/net/socket.c b/net/socket.c
index d32eb37e1efb..0526354b366f 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -994,14 +994,21 @@ void __sock_recv_timestamp(struct msghdr *msg, struct sock *sk,
 	ktime_t hwtstamp;
 	u32 tsflags;
 
+	tsflags = READ_ONCE(sk->sk_tsflags);
+
 	/* Race occurred between timestamp enabling and packet
 	   receiving.  Fill in the current time for now. */
 	if (need_software_tstamp && skb->tstamp == 0) {
-		__net_timestamp(skb);
+		ktime_t now;
+
+		if (!(tsflags & SOF_TIMESTAMPING_BIND_CLOCKID))
+			__net_timestamp(skb);
+		else if (swtstamp_fill_now(skb, sk, &now))
+			skb->tstamp = now;
 		false_tstamp = 1;
 	}
 
-	if (need_software_tstamp) {
+	if (need_software_tstamp && skb->tstamp) {
 		if (!sock_flag(sk, SOCK_RCVTSTAMPNS)) {
 			if (new_tstamp) {
 				struct __kernel_sock_timeval tv;
@@ -1034,7 +1041,6 @@ void __sock_recv_timestamp(struct msghdr *msg, struct sock *sk,
 	}
 
 	memset(&tss, 0, sizeof(tss));
-	tsflags = READ_ONCE(sk->sk_tsflags);
 	if (tsflags & SOF_TIMESTAMPING_SOFTWARE &&
 	    (tsflags & SOF_TIMESTAMPING_RX_SOFTWARE ||
 	    skb_is_err_queue(skb) ||

-- 
2.34.1

