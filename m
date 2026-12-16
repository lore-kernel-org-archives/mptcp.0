Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408433;
	b=obREgcij1LBH8dYxPeXzujuzBMbW+8OfFNIXDRDc4iHbgNjIjk8EdcoIJt5TCqKUkyVU
	 W2pEb94UpRx62Ct3gCmRJoGSADODNGMQlRnvZXrtKso18s7ttKuiguAvsIumbAwtQ1x5M
	 WCc243/RBFQHZnyOYntVVbuFADQDnw1xvZRHwUFhXLJI6k/cQlykeJQP/0Ml6nR/c5tOD
	 7P4VPhEemQMIvyqVf4ZTrlgk02Tvbx54Kb+Gr/N2kWqz3+0vOJBXeQGL3UEyAvEDViurk
	 djmaAevacr7p99jwXKeiF4gRGCCbVq7x0afpW4FXfObAhfWf7Lsr75XaTAM2dEmFTkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AJFHLLHl5VwrO9rIDlB8ya45ot1YTSp87nNANq4jXp4=;
	b=q8weLz6b0teAZV/RebVpQcuAAYwxazd9eeT6LlTKEGaarJ8G4hijdKppM2mONfzsZRyy
	 H9xOv9ntC/Rj5Ghlr6RAb1/21LcsA4CyAv4x3BEeYTBLVG5Gta1bOrNPBIoimRX2BJ1oc
	 W6HSmAEKiKa2RkrTv+rhI6vQFG/yV41zAcKj9g1SrVVLZOoAGKAx77nTsD1R29Moza/dA
	 wICY3HQS8CqVroawv/Qtt3T1YJTOStItYsJPdXZ92+MSz6/bGEgT4JsmOKKBZNlp42ijQ
	 dCbMKXvY1AE98GvFKzQxKDR6vyeexE8bHe+w971Zbta2yTTnss1KDE74zNA5QgkpBBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqs7X6DX;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0996D606A31D
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 08:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0996D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqs7X6DX
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4fb5d96b3so20333147b3.1
        for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 00:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408432; x=1798013232; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AJFHLLHl5VwrO9rIDlB8ya45ot1YTSp87nNANq4jXp4=;
        b=sqs7X6DXyIdslw8DfkKxlBipEqYl8NZcKU4uWcWLXgWER5XhE9FthxxPin8e9VnTq8
         uvzmZTzvK9cRUZApPxXHbLIrbM8mXcng39tlPxRB8Gi/eRrBnXN7vGt89uAz86lUxftu
         wFRVAvqvnGoBv92Rem4/HHRQD0m1/XrwZXLGRfv0/QWZTDzQnfMExxNAG/MkaoyDGNWw
         CM85Q8PjN07KyJ/JJBQKkgLAurg2QXRuIZHnK8GTDykovCN9fRoVEuFGzCRE1HzKzgaL
         peNhI0JFD+MDqVXi/6ST5yiNbivZznALfnYvCm1Yvhz90Tta9zkAMC5TZd05ziKRlc3G
         Ve0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408432; x=1798013232;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AJFHLLHl5VwrO9rIDlB8ya45ot1YTSp87nNANq4jXp4=;
        b=uJNUYL/Umjd3u1PdbmfgLZ3x2JhoMHDOUvgUGlOrcOWXTimMQO031xYsjBYanqXnsq
         ZvgywijwwvCv96iLSsKrXuo0ewD4LcimNICuzi6Q7xclM2sZy/2C0oGoz1sNQbKHudnJ
         oxivyZWdBB7wkerc8QBs6l8xVQqAYV91hcfHjxlFcAK7maNl1MOV7Py1BZC/xEzILNcD
         Tkhu0wSGv5JVSVZb5zYRy8FYW1vH4lwrHxF40Ura6+eoI/6a77Jqt+zfdCoeNeKpt7Vo
         TC/2K6y5REH7m8Qz6pkpa5qChBw3IY+7cP634YXmrHrQU82q/iysstK0eD8U7QsRYl12
         s6FA==
X-Forwarded-Encrypted: i=1; AL+hErEr3jlPFSt7jXrh9JZnQdydb/90K2pnfhAp4itXBDR1C0D4wCEXaVytm17T5b6YeKeErQFGrA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGhI3UFvQwB87j9lMaMb6DqAyT7Q9/7katR6hPc5Sv/WkfJZxu5
	INoKM7aZcE6R9NAROADmB6X/JKVjm54TftcZ6B1BIsS1ByhRrxoDRquo
X-Gm-Gg: AZFdTZf2swSdm+Ao0lbbL3E9nebTGJx+WUyBKcJ3bLoXp77hvcEWLEFTkcXeNqPfV4J
	o/ebysTz5axcgcUwDUPMOhMpAGzCMhhkQEwCxDJKqvEcolWAsHrzW5S2SaI9+SNxbOaShSqWoqm
	m9OiCIwe3U4n1ZM+65OZUxg6I0AmSE3KRgaxLp3vzKYDgPvHq0Dbd45mqO1rG1V5DmuPztNjK/9
	jtODmv52gpdy3UpKmMXaATJ2+wHrsAuxJ08+gVzkaLXbGTiSEzU8CIe1aRMllH/bAKO+CK5Ryfl
	afxQsQSrmSsGG0KZEuRlKtJerH9inF924du5ouO4xl/5sCFLpNAIwYh6vT9rGx8IK5HNW/Sou3h
	zfGYOTeQ77fsndQmehhjoNXGtVZiEOwB4hepGwbDCryNFfpBusSJT54j9inn92jiv4vJW9THLUt
	oELlWQCKzvJpGfoIe666RrnDD5u3g6srmU//6q+adVE6DyTBLvmJ7vlJtCVqREN68bgf/lu1gLt
	bG85AwYBkuev+aeliZol9TLSWVmgLaLhRS2cHLKFfy0apiRp/CkAD67KF31Lk98eGQKt3uJFdRU
	z6zTCfbPRt08uaIM3nebcjvr7PdtfIfjGJHwvOozwNaobg0CR0dyq6/YOnGhzsBV54/wUykx+rJ
	ktnypzY2Kcdexhg==
X-Received: by 2002:a05:690c:698a:b0:8b3:b779:fb2c with SMTP id 00721157ae682-8b7bf272eccmr4813867b3.29.1797408431937;
        Wed, 16 Dec 2026 00:07:11 -0800 (PST)
Received: from VPN-158-226.vpn.usf.edu ([131.247.244.158])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8355f7fsm20979097b3.3.2026.12.16.00.07.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 00:07:11 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	Chengfeng Ye <nicoyip.dev@gmail.com>,
	Ruide Cao <caoruide123@gmail.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Yongjian Wang <echoowall@gmail.com>,
	Hyunwoo Kim <imv4bel@gmail.com>,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Subject: [PATCH net v3] ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4
Date: Wed, 16 Dec 2026 03:06:34 -0500
Message-ID: <20261216080634.11985-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

tcp_v4_err() and udp_err() look up the socket that sent the quoted
packet by its IPv4 address fields, and can find an IPv6 socket that
never sends IPv4. Such a socket holds the LOOPBACK4_IPV6 placeholder
(127.0.0.6) in those fields, which a remote sender can write in the
quoted header, and a UDP socket bound to :: is found by port alone.

The IPv4 handler then acts on the IPv6 socket. A Fragmentation Needed
caches an IPv4 route in it, which the next IPv6 transmit reads as an
rt6_info, 32 bytes past the end of the rtable:

  BUG: KASAN: slab-out-of-bounds in ip6_xmit+0x141/0x1020
  Read of size 8 at addr ff110000110c19d0 by task v4mapped_rtable/239

A destination unreachable aborts a pending IPv6 handshake, and
ipv4_sk_update_pmtu() reads a cached rt6_info as an rtable.

This is remotely reachable in at least three ways. A TCP child that
cookie_v6_check() creates from an ACK with a v4-mapped source address is
hashed by the placeholder (2^29 guesses for the cookie). An ordinary IPv6
connection is found the same way if its hash equals the hash of the
placeholder tuple (2^32 attempts, as long as nothing leaks the keys).
The third way is an L2TP tunnel socket over UDP/IPv6 bound to ::, which
is found by port alone.

Fix this where the handlers act on the socket:
- tcp_v4_err() ignores the error if the socket sends IPv6: its
  icsk_af_ops build an IPv6 header, or it is a request made from an
  IPv6 SYN. The address alone is not enough, as an IPv6 connection can
  have a v4-mapped local address.
- udp_err() and __udp4_lib_err_encap() ignore an IPv6 socket whose
  local address is neither :: nor v4-mapped, and ipv4_sk_update_pmtu()
  leaves a cached route of another family alone. The latter covers an
  unconnected kernel L2TP socket bound to ::, which sends IPv6.

Also, make mptcpv6_handle_mapped() and mptcp_subflow_tcp_fallback() use
WRITE_ONCE() so this can't introduce a data race with tcp_v4_err(),
which now reads icsk_af_ops even while the user owns the socket.

Tested on v7.4-rc7 and on stable 7.3, 6.18, 6.12, 6.6 and 6.1 with KASAN.
Without the patch, a forged ICMPv4 error triggers the report above
through each of the three routes; with it, none do. v4-mapped sockets
and dual-stack sockets that send IPv4 still get their ICMP errors.

I found the second and third remote routes during an LLM-based variant
analysis of netdev patches that had KASAN reports. Hyunwoo Kim found the
first route.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Hyunwoo Kim <imv4bel@gmail.com>
Link: https://lore.kernel.org/netdev/avFvW7nn7GIZmZ-a@v4bel/
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
v3:
- add testing info to the changelog (tested on all stable branches
  and mainline)
- remove an inaccurate comment (Sashiko netdev). I removed it because
  it would be 4 lines long otherwise.
- write icsk_af_ops with WRITE_ONCE() in mptcpv6_handle_mapped(), to
  pair with the lockless read in tcp_v4_err() (sashiko.dev) and do
  the same with mptcp_subflow_tcp_fallback()
v2: https://lore.kernel.org/netdev/20261210092521.16999-1-juanagusnicco@gmail.com/
- move the fix out of the IPv6 transmit path, to where the IPv4 ICMP
  handlers act on the socket
v1: https://lore.kernel.org/all/20261206170540.85663-1-juanagusnicco@gmail.com/

v1 drops a stray IPv4 route before IPv6 code uses it. This one keeps the
IPv4 handlers from acting on the socket at all. v2 and v3 apply to all
stable branches with a 3-way merge, unlike v1 which applies to 7.3 only.

Note that this does not address the root cause. IPv4 and IPv6 sockets
share the lookup tables, and no field says which family a socket is
currently using, so IPv4 code that finds a socket cannot tell whether it
sends IPv4 and has to work it out for itself. I think a more robust fix is
better suited for net-next and I am working on one.

I confirmed the three remote routes mentioned above. The first was on an
nginx server running on Ubuntu 24.04. A remote reproducer guessed the
cookie in 152 minutes and the kernel panicked on a pointer it read out
of bounds. The second one was also confirmed but with the keys given to
the reproducer. The third one was confirmed too, no brute force
required. I can share the reproducers with the maintainers on request.

See the commit message for how the patch was tested. I also tested it
on net eb71efcafb3c, with the same results.

I also confirmed that with strict KCSAN, a plain store in
mptcpv6_handle_mapped() or in mptcp_subflow_tcp_fallback() gets a
data-race report against tcp_v4_err(), and WRITE_ONCE() does not.

DCCP in 6.1 to 6.12 has the same lookup in dccp_v4_err(). It was
removed upstream, so that needs a separate stable-only patch.

Regarding Hyunwoo's patch, it stops route 1 but not the other 2. It may
still be worth applying because it stops IPv6 packets from opening a
connection that the server attributes to an IPv4 address.

 net/ipv4/route.c     |  3 ++-
 net/ipv4/tcp_ipv4.c  | 28 ++++++++++++++++++++++++++++
 net/ipv4/udp.c       | 15 ++++++++++++++-
 net/mptcp/protocol.h |  2 +-
 net/mptcp/subflow.c  |  2 +-
 5 files changed, 46 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/route.c b/net/ipv4/route.c
index cd69242afab0..e59096cc0310 100644
--- a/net/ipv4/route.c
+++ b/net/ipv4/route.c
@@ -1175,7 +1175,8 @@ void ipv4_sk_update_pmtu(struct sk_buff *skb, struct sock *sk, u32 mtu)
 
 	odst = sk_dst_get(sk);
 
-	if (sock_owned_by_user(sk) || !odst) {
+	if (sock_owned_by_user(sk) || !odst ||
+	    odst->ops->family != AF_INET) {
 		__ipv4_sk_update_pmtu(skb, sk, mtu);
 		goto out;
 	}
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 525b9baf0f38..2c3fb9e0a4ae 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -490,6 +490,23 @@ void tcp_ld_RTO_revert(struct sock *sk, u32 seq)
  *
  */
 
+/* Checks the ops, not sk_family, because v4-mapped sockets and requests
+ * made from an IPv4 SYN are AF_INET6 too but send IPv4.
+ */
+static bool tcp_sk_sends_ipv6(const struct sock *sk)
+{
+#if IS_ENABLED(CONFIG_IPV6)
+	if (sk->sk_family != AF_INET6)
+		return false;
+	if (sk->sk_state == TCP_NEW_SYN_RECV)
+		return inet_reqsk(sk)->rsk_ops->family == AF_INET6;
+	return READ_ONCE(inet_csk(sk)->icsk_af_ops)->net_header_len ==
+	       sizeof(struct ipv6hdr);
+#else
+	return false;
+#endif
+}
+
 int tcp_v4_err(struct sk_buff *skb, u32 info)
 {
 	const struct iphdr *iph = (const struct iphdr *)skb->data;
@@ -529,6 +546,11 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 
 	seq = ntohl(th->seq);
 	if (sk->sk_state == TCP_NEW_SYN_RECV) {
+		if (unlikely(tcp_sk_sends_ipv6(sk))) {
+			sock_gen_put(sk);
+			__ICMP_INC_STATS(net, ICMP_MIB_INERRORS);
+			return -ENOENT;
+		}
 		tcp_req_err(sk, seq, type == ICMP_PARAMETERPROB ||
 				     type == ICMP_TIME_EXCEEDED ||
 				     (type == ICMP_DEST_UNREACH &&
@@ -542,6 +564,12 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 	}
 
 	bh_lock_sock(sk);
+	if (unlikely(tcp_sk_sends_ipv6(sk))) {
+		bh_unlock_sock(sk);
+		sock_put(sk);
+		__ICMP_INC_STATS(net, ICMP_MIB_INERRORS);
+		return -ENOENT;
+	}
 	/* If too many ICMPs get dropped on busy
 	 * servers this needs to be solved differently.
 	 * We do take care of PMTU discovery (RFC1191) special case :
diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index a736f0483f22..10fb54148d74 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -859,6 +859,17 @@ static int __udp4_lib_err_encap_no_sk(struct sk_buff *skb, u32 info)
 	return -ENOENT;
 }
 
+static bool inet6_sk_no_ipv4_addr(const struct sock *sk)
+{
+#if IS_ENABLED(CONFIG_IPV6)
+	return sk->sk_family == AF_INET6 &&
+	       !ipv6_addr_any(&sk->sk_v6_rcv_saddr) &&
+	       !ipv6_addr_v4mapped(&sk->sk_v6_rcv_saddr);
+#else
+	return false;
+#endif
+}
+
 /* Try to match ICMP errors to UDP tunnels by looking up a socket without
  * reversing source and destination port: this will match tunnels that force the
  * same destination port on both endpoints (e.g. VXLAN, GENEVE). Note that
@@ -911,7 +922,7 @@ static struct sock *__udp4_lib_err_encap(struct net *net,
 		up = udp_sk(sk);
 
 		lookup = READ_ONCE(up->encap_err_lookup);
-		if (!lookup || lookup(sk, skb))
+		if (!lookup || inet6_sk_no_ipv4_addr(sk) || lookup(sk, skb))
 			sk = NULL;
 	}
 
@@ -964,6 +975,8 @@ int udp_err(struct sk_buff *skb, u32 info)
 			       iph->saddr, uh->source, skb->dev->ifindex,
 			       inet_sdif(skb), NULL);
 
+	if (sk && unlikely(inet6_sk_no_ipv4_addr(sk)))
+		sk = NULL;
 	if (!sk || READ_ONCE(udp_sk(sk)->encap_type)) {
 		/* No socket for error: try tunnels before discarding */
 		if (static_branch_unlikely(&udp_encap_needed_key)) {
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 73bd9a3008f6..76b903de6136 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -942,7 +942,7 @@ static inline void mptcp_subflow_tcp_fallback(struct sock *sk,
 	sk->sk_write_space = sk_stream_write_space;
 	sk->sk_error_report = ctx->tcp_error_report;
 
-	inet_csk(sk)->icsk_af_ops = ctx->icsk_af_ops;
+	WRITE_ONCE(inet_csk(sk)->icsk_af_ops, ctx->icsk_af_ops);
 }
 
 void __init mptcp_proto_init(void);
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 3c2aff563575..836e65376ee1 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1657,7 +1657,7 @@ void mptcpv6_handle_mapped(struct sock *sk, bool mapped)
 		return;
 
 	subflow->icsk_af_ops = icsk->icsk_af_ops;
-	icsk->icsk_af_ops = target;
+	WRITE_ONCE(icsk->icsk_af_ops, target);
 }
 #endif
 

base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
-- 
2.53.0

