Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176372;
	b=ohMvBA8aFCJ8T0i8TAGMqShzYf40KOszP8W7C952GW9KCHyBPNYPabWNKF0aNG47/L0m
	 wthZj+13xdupgLUsbqKPT+/6jaNrCe/YfOi7QmcSbnYOEUB8DLwp607G5dgrioKFZfgcC
	 HNyVANFt+yIFd9MbGnAr2Hp/P6nt05vNRi/QYZQKxOH10AUGd7kiLXKj3B/fShBpv/+bx
	 nCY+/b7VN/uBDjyf17FpTxM102gU2EFtxn24T8go9uagaCWGm0ckU2DpYHVt82kZM2vOD
	 QJLiM+ZM30PLvHJHi+0VIL5cqnvSTPHgdB7aYsA469cyMlIItIn6vj4a27Y4BvixE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176372;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=3cHJSJT7q4D0qyPRYoYjfRAxFfdbWUCUtM0eoj5AV6A=;
	b=qh9QYtwaN445pVmZvtnEQR7J2zFy/1e2RXlyJY/h5B2fpO1S1E5topsjVzlmhW5WWdUo
	 J+CJ2vgslSg1KXOS8GZ8iU/XvHKIGtwisX+/EBVAJI2X7xC9yh9Xp8X+KILz1hcp6OiQf
	 YnaSVl/faTMB7w68FOC4x4yZ3KZe8L7zu0Vr8uny0WUpyNyI7fil/SZtUuv+PFRPHMfde
	 4/qtt1FN5DDUeigOjhb5f2BznaFBFnqXx0YXECFiLnNnk/D0Ut1dKzXUlhvtaWaCT+TPe
	 d1bFlvDJRWDcLWNHDv/t8MKxjinlSCqDScLZQwGz8nKEDkTa057foIS9eY/ynsIR9BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NKX2cRr8;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE5960A3804
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 05:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE5960A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NKX2cRr8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798176372; x=1829712372;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=3cHJSJT7q4D0qyPRYoYjfRAxFfdbWUCUtM0eoj5AV6A=;
  b=NKX2cRr8eaD5SCH4M4ml7lM1QD1rqmJNOCw/LecH7mn15r9ofsH/8by8
   Fr9Iw73lIJS/MA2JBiJNUvv+gPu0+IzWRm2Q2qNNk0pEyuLxl85myRHVV
   RoENXiyJ04xXiKdfJq4Jgs32r/tf5P6EmHqL1Cp40b04CRDsBFDoFY8IR
   MMsBwGCDdhy+K6/t8iYs8knaffKwmj7vMzR9+4Hqg5vzrRzs3QOayIC7v
   kGd4K8NzLEXoL/EBX1mUER0042LirJ2VZZTBDkykWOWUyj9hHi09B5DGa
   o0E+mCOxiI1c1gnLoldL19guAatjfjyiy7ob2e1bTMo3uKpEJO9yw9K/7
   g==;
X-CSE-ConnectionGUID: kiy2tqWBR9GIZV9m/j/rkA==
X-CSE-MsgGUID: dZGT8VLOTLeiRJH/bYc5OA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7134055"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7134055"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:26:11 -0800
X-CSE-ConnectionGUID: NzrCrTCWQQOOf2A3hZ3Lxw==
X-CSE-MsgGUID: vMNwOasAQCG1IakUhlO78w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21324325"
Received: from timelab-spr11.jf.intel.com ([10.166.4.187])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 21:26:11 -0800
From: Christopher S M Hall <christopher.s.hall@intel.com>
Date: Fri, 25 Dec 2026 05:12:37 +0000
Subject: [PATCH RFC net-next 08/10] packet: Support
 SOF_TIMESTAMPING_BIND_CLOCKID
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
Message-Id: <20261225-auxclock_v3_netnext-v1-8-c90526c21bd4@intel.com>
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

Enable SOF_TIMESTAMPING_BIND_CLOCKID on AF_PACKET sockets across
recvmsg(), PACKET_MMAP RX_RING (TPACKET_V1..V3), and TX_RING.

- packet_rcv() and packet_rcv_spkt() resolve skb->swtstamp into
  skb->tstamp after ensuring the skb is not shared.
- tpacket_rcv() converts skb->swtstamp directly into the ring header via
  tpacket_get_bound_timestamp() without mutating skb->tstamp, and clones
  copy_skb when SOF_TIMESTAMPING_BIND_CLOCKID is set so ancillary reads
  via PACKET_COPY_THRESH observe the bound timestamp without affecting
  other ptype handlers.
- TPACKET_V3 block headers read the bound clock in prb_open_block() and
  the empty-block path of prb_close_block().
- TX_RING frames attach zerocopy ubufs whose completion callback
  (tpacket_ubuf_complete()) runs from skb_orphan_frags_rx() inside
  __skb_tstamp_tx() and reads orig_skb->tstamp. Temporarily stamp
  orig_skb around skb_clone() via skb_clone_stamped() so the TX_RING
  frame receives the bound-clock software timestamp.

Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
---
 net/core/skbuff.c      | 24 +++++++++++++-
 net/core/sock.c        |  2 ++
 net/packet/af_packet.c | 86 ++++++++++++++++++++++++++++++++++++++++++--------
 3 files changed, 97 insertions(+), 15 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index ea623d70cfd3..f4cb3ffec3d8 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6160,6 +6160,25 @@ static void skb_tstamp_tx_report_bpf_timestamping(struct sk_buff *skb,
 	bpf_skops_tx_timestamping(sk, skb, op);
 }
 
+/*
+ * Orphaning a zerocopy PF_PACKET frame completes the TX_RING entry, which
+ * reads its software timestamp from @orig_skb.
+ */
+static struct sk_buff *skb_clone_stamped(struct sk_buff *orig_skb, ktime_t kt)
+{
+	ktime_t tstamp = orig_skb->tstamp;
+	u8 type = orig_skb->tstamp_type;
+	struct sk_buff *skb;
+
+	orig_skb->tstamp = kt;
+	orig_skb->tstamp_type = SKB_CLOCK_REALTIME;
+	skb = skb_clone(orig_skb, GFP_ATOMIC);
+	orig_skb->tstamp = tstamp;
+	orig_skb->tstamp_type = type;
+
+	return skb;
+}
+
 void __skb_tstamp_tx(struct sk_buff *orig_skb,
 		     const struct sk_buff *ack_skb,
 		     struct skb_shared_hwtstamps *hwtstamps,
@@ -6205,7 +6224,10 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb,
 #endif
 			skb = alloc_skb(0, GFP_ATOMIC);
 	} else {
-		skb = skb_clone(orig_skb, GFP_ATOMIC);
+		if (bound && tstype == SCM_TSTAMP_SND && skb_zcopy(orig_skb))
+			skb = skb_clone_stamped(orig_skb, bound_kt);
+		else
+			skb = skb_clone(orig_skb, GFP_ATOMIC);
 
 		if (skb && skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
 			kfree_skb(skb);
diff --git a/net/core/sock.c b/net/core/sock.c
index 7c30f9c6fe64..ac5bc9e3d038 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -912,6 +912,8 @@ static int sock_timestamping_bind_phc(struct sock *sk, int phc_index)
 static bool sock_bind_clockid_capable(const struct sock *sk)
 {
 	switch (sk->sk_family) {
+	case AF_PACKET:
+		return true;
 	case AF_INET:
 	case AF_INET6:
 		/* Only protocols that resolve the bound clock on receive. */
diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index a62fb078b052..5b0dfb5801aa 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -204,7 +204,7 @@ static bool prb_retire_current_block(struct tpacket_kbdq_core *,
 		struct packet_sock *, unsigned int status);
 static int prb_queue_frozen(struct tpacket_kbdq_core *);
 static void prb_open_block(struct tpacket_kbdq_core *,
-		struct tpacket_block_desc *);
+		struct tpacket_block_desc *, struct packet_sock *);
 static enum hrtimer_restart prb_retire_rx_blk_timer_expired(struct hrtimer *);
 static void prb_fill_rxhash(struct tpacket_kbdq_core *, struct tpacket3_hdr *);
 static void prb_clear_rxhash(struct tpacket_kbdq_core *,
@@ -473,6 +473,32 @@ static __u32 tpacket_get_timestamp(struct sk_buff *skb, struct timespec64 *ts,
 	return 0;
 }
 
+/* A socket bound to a clock only gets software timestamps from that clock. */
+static __u32 tpacket_get_bound_timestamp(struct sk_buff *skb, struct sock *sk,
+					 struct timespec64 *ts,
+					 unsigned int flags)
+{
+	__u32 ts_status;
+	ktime_t kt;
+
+	ts_status = tpacket_get_timestamp(skb, ts,
+					  flags & ~SOF_TIMESTAMPING_SOFTWARE);
+	if (ts_status)
+		return ts_status;
+
+	if (swtstamp_skb_time(skb, sk, &kt)) {
+		*ts = ktime_to_timespec64(kt);
+		return TP_STATUS_TS_SOFTWARE;
+	}
+
+	if (swtstamp_fill_now(skb, sk, &kt))
+		*ts = ktime_to_timespec64(kt);
+	else
+		*ts = (struct timespec64){};
+
+	return 0;
+}
+
 static __u32 __packet_set_timestamp(struct packet_sock *po, void *frame,
 				    struct sk_buff *skb)
 {
@@ -674,7 +700,7 @@ static void init_prb_bdqc(struct packet_sock *po,
 		      CLOCK_MONOTONIC, HRTIMER_MODE_REL_SOFT);
 	hrtimer_start(&p1->retire_blk_timer, p1->interval_ktime,
 		      HRTIMER_MODE_REL_SOFT);
-	prb_open_block(p1, pbd);
+	prb_open_block(p1, pbd, po);
 }
 
 /*
@@ -752,7 +778,7 @@ static enum hrtimer_restart prb_retire_rx_blk_timer_expired(struct hrtimer *t)
 			 * opening a block thaws the queue,restarts timer
 			 * Thawing/timer-refresh is a side effect.
 			 */
-			prb_open_block(pkc, pbd);
+			prb_open_block(pkc, pbd, po);
 		}
 	}
 
@@ -796,6 +822,24 @@ static void prb_flush_block(struct tpacket_kbdq_core *pkc1,
 #endif
 }
 
+/* A socket bound to a clock timestamps its blocks in that clock. */
+static void packet_get_swtime(const struct packet_sock *po,
+			      struct timespec64 *ts)
+{
+	const struct sock *sk = &po->sk;
+	ktime_t kt;
+
+	if (!(READ_ONCE(sk->sk_tsflags) & SOF_TIMESTAMPING_BIND_CLOCKID)) {
+		ktime_get_real_ts64(ts);
+		return;
+	}
+
+	if (swtstamp_clock_now(READ_ONCE(sk->sk_swtstamp_clockid), &kt))
+		*ts = ktime_to_timespec64(kt);
+	else
+		*ts = (struct timespec64){};
+}
+
 /*
  * Side effect:
  *
@@ -832,7 +876,8 @@ static void prb_close_block(struct tpacket_kbdq_core *pkc1,
 		 * blocks. See prb_retire_rx_blk_timer_expired().
 		 */
 		struct timespec64 ts;
-		ktime_get_real_ts64(&ts);
+
+		packet_get_swtime(po, &ts);
 		h1->ts_last_pkt.ts_sec = ts.tv_sec;
 		h1->ts_last_pkt.ts_nsec	= ts.tv_nsec;
 	}
@@ -867,7 +912,7 @@ static void prb_thaw_queue(struct tpacket_kbdq_core *pkc)
  * called may cause hrtimer to be removed and enqueued repeatedly.
  */
 static void prb_open_block(struct tpacket_kbdq_core *pkc1,
-	struct tpacket_block_desc *pbd1)
+	struct tpacket_block_desc *pbd1, struct packet_sock *po)
 {
 	struct timespec64 ts;
 	struct tpacket_hdr_v1 *h1 = &pbd1->hdr.bh1;
@@ -882,7 +927,7 @@ static void prb_open_block(struct tpacket_kbdq_core *pkc1,
 	BLOCK_NUM_PKTS(pbd1) = 0;
 	BLOCK_LEN(pbd1) = BLK_PLUS_PRIV(pkc1->blk_sizeof_priv);
 
-	ktime_get_real_ts64(&ts);
+	packet_get_swtime(po, &ts);
 
 	h1->ts_first_pkt.ts_sec = ts.tv_sec;
 	h1->ts_first_pkt.ts_nsec = ts.tv_nsec;
@@ -961,7 +1006,7 @@ static void *prb_dispatch_next_block(struct tpacket_kbdq_core *pkc,
 	 * open this block and return the offset where the first packet
 	 * needs to get stored.
 	 */
-	prb_open_block(pkc, pbd);
+	prb_open_block(pkc, pbd, po);
 	return (void *)pkc->nxt_offset;
 }
 
@@ -1100,7 +1145,7 @@ static void *__packet_lookup_frame_in_block(struct packet_sock *po,
 			 * opening a block also thaws the queue.
 			 * Thawing is a side effect.
 			 */
-			prb_open_block(pkc, pbd);
+			prb_open_block(pkc, pbd, po);
 		}
 	}
 
@@ -1938,6 +1983,8 @@ static int packet_rcv_spkt(struct sk_buff *skb, struct net_device *dev,
 	/* drop conntrack reference */
 	nf_reset_ct(skb);
 
+	swtstamp_resolve(skb, sk);
+
 	spkt = &PACKET_SKB_CB(skb)->sa.pkt;
 
 	if (dev_has_header(dev))
@@ -2251,6 +2298,8 @@ static int packet_rcv(struct sk_buff *skb, struct net_device *dev,
 	/* drop conntrack reference */
 	nf_reset_ct(skb);
 
+	swtstamp_resolve(skb, sk);
+
 	spin_lock(&sk->sk_receive_queue.lock);
 	po->stats.stats1.tp_packets++;
 	sock_skb_set_dropcount(sk, skb);
@@ -2295,6 +2344,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 	__u32 ts_status;
 	unsigned int slot_id = 0;
 	int vnet_hdr_sz = 0;
+	bool bind_clockid;
 
 	/* struct tpacket{2,3}_hdr is aligned to a multiple of TPACKET_ALIGNMENT.
 	 * We may add members to them until current aligned size without forcing
@@ -2308,6 +2358,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 
 	sk = pt->af_packet_priv;
 	po = pkt_sk(sk);
+	bind_clockid = READ_ONCE(sk->sk_tsflags) & SOF_TIMESTAMPING_BIND_CLOCKID;
 
 	if (!net_eq(dev_net(dev), sock_net(sk)))
 		goto drop;
@@ -2365,7 +2416,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 		if (macoff + snaplen > po->rx_ring.frame_size) {
 			if (READ_ONCE(po->copy_thresh) &&
 			    atomic_read(&sk->sk_rmem_alloc) < sk->sk_rcvbuf) {
-				if (skb_shared(skb)) {
+				if (skb_shared(skb) || bind_clockid) {
 					copy_skb = skb_clone(skb, GFP_ATOMIC);
 				} else {
 					copy_skb = skb_get(skb);
@@ -2375,6 +2426,8 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 					memset(&PACKET_SKB_CB(copy_skb)->sa.ll, 0,
 					       sizeof(PACKET_SKB_CB(copy_skb)->sa.ll));
 					skb_set_owner_r(copy_skb, sk);
+					if (bind_clockid)
+						_swtstamp_resolve(copy_skb, sk);
 				}
 			}
 			snaplen = po->rx_ring.frame_size - macoff;
@@ -2443,11 +2496,16 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 	/* Always timestamp; prefer an existing software timestamp taken
 	 * closer to the time of capture.
 	 */
-	ts_status = tpacket_get_timestamp(skb, &ts,
-					  READ_ONCE(po->tp_tstamp) |
-					  SOF_TIMESTAMPING_SOFTWARE);
-	if (!ts_status)
-		ktime_get_real_ts64(&ts);
+	if (bind_clockid) {
+		ts_status = tpacket_get_bound_timestamp(skb, sk, &ts,
+							READ_ONCE(po->tp_tstamp));
+	} else {
+		ts_status = tpacket_get_timestamp(skb, &ts,
+						  READ_ONCE(po->tp_tstamp) |
+						  SOF_TIMESTAMPING_SOFTWARE);
+		if (!ts_status)
+			ktime_get_real_ts64(&ts);
+	}
 
 	status |= ts_status;
 

-- 
2.34.1

