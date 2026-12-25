Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176372;
	b=nM9s+UQ6+BnyA+952a6qyAmjRzoPrxjqTNo7UtwsmTcQCH5zJfoHvk1YHN2EBP2aalzU
	 Zf9TQfYx/wwHJQxT/iYfAAlgcGo+qbd9Sx3TL6oVp7fOKC7KWUofqbzZQiaqC79IWXmxJ
	 6nQ/ywwB528/1TKiQbFWK9fYHK5fdBtLW31iN4IyhVnrClRs5f9APBcxrsZEKv1wLV7mW
	 EcgYFclfgeUuK0Oid5/Az9UMGf65htpb71HajLgrjRezpIMQUp23GtrSM0dHTs6UMTeU1
	 k1ibUd1gLjQ1iB2MgQSH/pdyjMeNs2jz8v8693tUAGc4qsWXtb2Na/ThSNS+gR7KpGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176372;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=AAfcqrAVTxHX5mePpY8cd8I+eOxmVco1XaqfnBUCAiE=;
	b=YdXeaUJwMa0Fnh1QO87/WitOhOwWlrb7BCx0UYrta51pKbWlj3QG/hwk5TEzoEB/67f/
	 L92tJTV3cSxC0SHZNDT/2tetfEU/B3rIU2+G+8HWJ8DzwN/skDCvrWPNqrMgF8QOPD+br
	 cp+DC0xj68bBOTWB9XyMl+WLwq973SDI8fuIot96n9vnEUz/DNP8lMButqaArF6qsgJMD
	 FLeFNQFFWZZiN0sfhmZYRJuiNmZzxN0ZihwwDCk1BrbX/Me0L47eSEiVUTYobGA4zNgsX
	 sR6U726OippN2ZAkLptusNSi5eRCsIw9EULSSkKN+UAzFY0qscWPFX3stzarrkzOUGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iWF1IWKf;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8868460A3802
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 05:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8868460A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iWF1IWKf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798176372; x=1829712372;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=AAfcqrAVTxHX5mePpY8cd8I+eOxmVco1XaqfnBUCAiE=;
  b=iWF1IWKfZFRMW0NyUj8Nvnh7irc9nhUA6c1JzusyegCT9bn6wXG4UmW/
   Ve2yuMnDfcxkumplSPtiTu7bPTy0FTkRYRJCTex2YWvIAZLsAiKrc9NYk
   oBlQL22rjxItUK3bjFhpT1C3uxofbahVg5pvch1pHSu2mp4oLSTnDf5HT
   9U4c9d03w+UxUAgvXLxC0pQcCvq08ZsB3hXFRv5O8CkP/ll0mEvu4F5al
   WLdlX5lJA/xKOGQe4296mQm8R8GodZvQRcaFze61kL9UTm74CaE0H//lx
   M0mHvKM+QzzTzlOYDBrnCKalioFnsTusPUbdCxOtrFpSksi+HEpJ70sm0
   g==;
X-CSE-ConnectionGUID: wW5akVrKRFWgx39YJ8mVPw==
X-CSE-MsgGUID: DoQ9uMu2S5qVV8LJTYcbGg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7134044"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7134044"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:26:11 -0800
X-CSE-ConnectionGUID: XMtyn+BdSfmFSX+niBG71Q==
X-CSE-MsgGUID: BQV9Zp0kSBCUDZrF9kR1YA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21324317"
Received: from timelab-spr11.jf.intel.com ([10.166.4.187])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 21:26:10 -0800
From: Christopher S M Hall <christopher.s.hall@intel.com>
Date: Fri, 25 Dec 2026 05:12:36 +0000
Subject: [PATCH RFC net-next 07/10] inet: Support
 SOF_TIMESTAMPING_BIND_CLOCKID on TCP, UDP, MPTCP, and RAW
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
Message-Id: <20261225-auxclock_v3_netnext-v1-7-c90526c21bd4@intel.com>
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

Resolve skb->swtstamp into skb->tstamp on packet delivery for IPv4 and
IPv6 UDP, RAW, TCP, and MPTCP sockets, and allow binding these socket
types with SOF_TIMESTAMPING_BIND_CLOCKID. This is necessarily more
limited than CLOCK_REALTIME only timestamping because timestamp resolution
must be done in the protocol specific socket enqueue path.

swtstamp_resolve() mutates skb->tstamp, so it is called only once the
skb is exclusively owned by the destination path:
- UDP: in udp_queue_rcv_skb() and udpv6_queue_rcv_skb() prior to
  unexpected GSO segmentation so all resulting segments inherit the
  resolved timestamp.
- RAW: in raw_rcv_skb() and rawv6_rcv_skb() where multicast/broadcast
  cloning has already occurred.
- TCP and MPTCP: in tcp_v4_rcv() and tcp_v6_rcv() after socket filter
  acceptance on both the SYN-RECV child creation and established/listen
  paths; MPTCP subflows receive through the TCP stack.

Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
---
 net/core/sock.c     | 7 +++++++
 net/ipv4/raw.c      | 1 +
 net/ipv4/tcp_ipv4.c | 2 ++
 net/ipv4/udp.c      | 1 +
 net/ipv6/raw.c      | 1 +
 net/ipv6/tcp_ipv6.c | 2 ++
 net/ipv6/udp.c      | 1 +
 7 files changed, 15 insertions(+)

diff --git a/net/core/sock.c b/net/core/sock.c
index da22af4d4742..7c30f9c6fe64 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -912,6 +912,13 @@ static int sock_timestamping_bind_phc(struct sock *sk, int phc_index)
 static bool sock_bind_clockid_capable(const struct sock *sk)
 {
 	switch (sk->sk_family) {
+	case AF_INET:
+	case AF_INET6:
+		/* Only protocols that resolve the bound clock on receive. */
+		return sk->sk_type == SOCK_RAW ||
+		       sk->sk_protocol == IPPROTO_TCP ||
+		       sk->sk_protocol == IPPROTO_UDP ||
+		       sk->sk_protocol == IPPROTO_MPTCP;
 	default:
 		return false;
 	}
diff --git a/net/ipv4/raw.c b/net/ipv4/raw.c
index f33a9dfc5309..6715e010422a 100644
--- a/net/ipv4/raw.c
+++ b/net/ipv4/raw.c
@@ -306,6 +306,7 @@ static int raw_rcv_skb(struct sock *sk, struct sk_buff *skb)
 
 	/* Charge it to the socket. */
 
+	swtstamp_resolve(skb, sk);
 	ipv4_pktinfo_prepare(sk, skb, true);
 	reason = sock_queue_rcv_skb_reason(sk, skb);
 	if (reason) {
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index ff8022a05bac..b508af15b148 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -2224,6 +2224,7 @@ int tcp_v4_rcv(struct sk_buff *skb)
 		if (!drop_reason) {
 			th = (const struct tcphdr *)skb->data;
 			iph = ip_hdr(skb);
+			swtstamp_resolve(skb, sk);
 			tcp_v4_fill_cb(skb, iph, th);
 			nsk = tcp_check_req(sk, skb, req, false, &req_stolen,
 					    &drop_reason);
@@ -2291,6 +2292,7 @@ int tcp_v4_rcv(struct sk_buff *skb)
 
 	th = (const struct tcphdr *)skb->data;
 	iph = ip_hdr(skb);
+	swtstamp_resolve(skb, sk);
 	tcp_v4_fill_cb(skb, iph, th);
 	TCP_SKB_CB(skb)->tcp_tw_isn = isn;
 
diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index 10fb54148d74..71d44aab0757 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -2497,6 +2497,7 @@ static int udp_queue_rcv_skb(struct sock *sk, struct sk_buff *skb)
 	struct sk_buff *next, *segs;
 	int ret;
 
+	swtstamp_resolve(skb, sk);
 	if (likely(!udp_unexpected_gso(sk, skb)))
 		return udp_queue_rcv_one_skb(sk, skb);
 
diff --git a/net/ipv6/raw.c b/net/ipv6/raw.c
index 095e355ca162..f4c3f9fb9787 100644
--- a/net/ipv6/raw.c
+++ b/net/ipv6/raw.c
@@ -361,6 +361,7 @@ static inline int rawv6_rcv_skb(struct sock *sk, struct sk_buff *skb)
 {
 	enum skb_drop_reason reason;
 
+	swtstamp_resolve(skb, sk);
 	if ((raw6_sk(sk)->checksum || rcu_access_pointer(sk->sk_filter)) &&
 	    skb_checksum_complete(skb)) {
 		sk_drops_inc(sk);
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 4cbbf4b50335..219a2dac7b20 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -1863,6 +1863,7 @@ INDIRECT_CALLABLE_SCOPE int tcp_v6_rcv(struct sk_buff *skb)
 		if (!drop_reason) {
 			th = (const struct tcphdr *)skb->data;
 			hdr = ipv6_hdr(skb);
+			swtstamp_resolve(skb, sk);
 			tcp_v6_fill_cb(skb, hdr, th);
 			nsk = tcp_check_req(sk, skb, req, false, &req_stolen,
 					    &drop_reason);
@@ -1930,6 +1931,7 @@ INDIRECT_CALLABLE_SCOPE int tcp_v6_rcv(struct sk_buff *skb)
 
 	th = (const struct tcphdr *)skb->data;
 	hdr = ipv6_hdr(skb);
+	swtstamp_resolve(skb, sk);
 	tcp_v6_fill_cb(skb, hdr, th);
 	TCP_SKB_CB(skb)->tcp_tw_isn = isn;
 
diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
index 83268f92b06c..76e74a8cbaaf 100644
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -887,6 +887,7 @@ static int udpv6_queue_rcv_skb(struct sock *sk, struct sk_buff *skb)
 	struct sk_buff *next, *segs;
 	int ret;
 
+	swtstamp_resolve(skb, sk);
 	if (likely(!udp_unexpected_gso(sk, skb)))
 		return udpv6_queue_rcv_one_skb(sk, skb);
 

-- 
2.34.1

