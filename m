Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621958;
	b=Ib8v77ryOSeyngxWJOBZ2N0Mnjy/myPLEUizvT1kq7/hTbNWtc8WQFw+5IoaqEvPoore
	 mk1fcYx+6udMkftmgdEJl0KoDjVvGLdQOZfoYbmL6OdxoZCoOeHjUB5ZsKnR7xs1Muyx3
	 pn+aeqc3PJMfqGtbQM4XYPEKUFGgntbr4+SVl4zFx9EmdRvH5C27i9KjofbIBI7kv6drB
	 GxS3L+bFsUh0uN0mLORpZLKdSMEAvIYenY2GwCOXrSOeWOXazuLZWkdTf5n2o3CM6/mek
	 SjBZ3Ud5CbDmdbtxIPqPQG/yaB6Ux05B0wHNPXHiQf28kRWrmQcPnq9LnUSspa+W2CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621958;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P4M2vqWitPTCzUQP2ZDzxEVdQFe2k09aSTxJ5heshho=;
	b=B0CdX/s4uUCYfp6AFfvVzt5LIW/BRo/FEkr5Sq9GiNsAtmOW1vVuKffh1c/EGwcYaom3
	 Kn0Y0ZQsl/Hig5D4/PH/cp8FvgDQ+K9+e7hZpwZ1Cx69xdOu0SQZZxzQ0QhFk8d7e7w3U
	 ZKEPgJvQmhxJfUJQ62hRDf2tVKSakiRe8IBOFFZf+lPXcgNwJh/YOV2OXa/5d/FLsHfzb
	 1FEUCIOucM5knGZ960lg2K7bBduaI+4YhT4+4G+T2WsP1vJNgkDfAm2+KWnxYbUMtTi1s
	 JJOLVUZO4A6E0vlkxocIb3uGp7GRxbJxWnGl4t36bULA5kXo+U56b6f4EG704Bv7JEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcM0+6s8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E18606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 09:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcM0+6s8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399B31F000DA;
	Wed, 30 Dec 2026 09:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621958;
	bh=P4M2vqWitPTCzUQP2ZDzxEVdQFe2k09aSTxJ5heshho=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XcM0+6s8nmLSkBH3WujBpA7M6iHAtytYFXu/TWnDFzLPAGJ+7Nw4GmvxuoOElcRVj
	 M33tfRj2+U+A6pzC3dpnDNRbZEL4XGS3aD9p51hPI7Xh83XppCfPQh6gpN6MmnXJd2
	 +r0jafryGqErDQJolE96a4HTUPx3S2IslU1eMZBFy+Y8bbC6hFoTn4bhxlHX4AIUun
	 btjXemIQew8RD38056OGYhoFvfb8J9lsBajxxHzaECqZ/IoePhdAELaHcE59y4D8jI
	 9c6GsTPJHG4Bo8mPURCxhCHGEloOsQ6NuTxL2N7crdFA+pkGfx5vONpshdmwU3nj6b
	 FwuPs2C/T/C5g==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 10:12:17 +0100
Subject: [PATCH mptcp-net v2 2/8] mptcp: don't drop small skbs in the
 backlog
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
Message-Id: <20261230-mptcp-rcv-small-skbs-v2-2-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3162; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=rbUYL5xboQd1i/p9SVO+UQvYa1yPMzNJXl6iE434nMI=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNTv3LNAx/ErvCuuTpzFqDbpawRybTiowaz36dMHm5h
 vEsKY2+jlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIm4rGZk+BGnOudC1MeoHfNK
 F1crijM4r+bMZQ1PmXO4SHztCs/liUAVm/55V32Jjz9SsHHFjBOZLw+tPZz/sZad26vOjd/VR4U
 DAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When the socket is owned by the user, the data received by the subflows
is queued in the backlog. Its limit depends on sk_rcvbuf: as for the
receive queue, small skbs can reach it well before the end of the
announced window. The data is then dropped, while it has already been
acked by the subflows: only MPTCP-level retransmissions can recover it.

This can happen when the socket is owned for a while, e.g. if the reader
is preempted. sk_rcvbuf should not be modified without owning the
socket: use the value it could be raised to instead, up to tcp_rmem[2],
with the same conditions as in the previous commit. As before, the
memory used by the receive queue is not taken into account here: data
can still be dropped later if both are really big at the same time.

This issue has been found by an AI code review agent (Clashiko), and
reproduced with messages of 20 bytes, and a real-time task regularly
preempting the reader for 20 ms: thousands of skbs were dropped, and the
transfer was then stuck, or a lot slower.

Fixes: e0e4d56b0505 ("mptcp: explicitly drop over memory limits")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v2: new, for an issue spotted by Clashiko.

Note: mptcp_max_rcvbuf() is only called when the previous limit has been
reached: no impact on the fast path.
---
 net/mptcp/protocol.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index bc24c6354e2b..8423cebd9844 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -297,16 +297,24 @@ static bool mptcp_can_ingest(const struct sock *sk)
 	       __mptcp_check_fallback(mptcp_sk(sk));
 }
 
+static int mptcp_max_rcvbuf(const struct sock *sk)
+{
+	int rcvbuf = READ_ONCE(sk->sk_rcvbuf);
+
+	if (READ_ONCE(sk->sk_userlocks) & SOCK_RCVBUF_LOCK ||
+	    tcp_under_memory_pressure(sk) ||
+	    sk_memory_allocated(sk) >= sk_prot_mem_limits(sk, 0))
+		return rcvbuf;
+
+	return max(rcvbuf, READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_rmem[2]));
+}
+
 /* "Inspired" by tcp_clamp_window(): avoid dropping data already acked by TCP */
 static void mptcp_clamp_window(struct sock *sk)
 {
-	int rmem = min(sk_rmem_alloc_get(sk),
-		       READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_rmem[2]));
+	int rmem = min(sk_rmem_alloc_get(sk), mptcp_max_rcvbuf(sk));
 
-	if (sk->sk_rcvbuf < rmem &&
-	    !(sk->sk_userlocks & SOCK_RCVBUF_LOCK) &&
-	    !tcp_under_memory_pressure(sk) &&
-	    sk_memory_allocated(sk) < sk_prot_mem_limits(sk, 0))
+	if (sk->sk_rcvbuf < rmem)
 		WRITE_ONCE(sk->sk_rcvbuf, rmem);
 }
 
@@ -791,7 +799,8 @@ static void __mptcp_add_backlog(struct sock *sk,
 	limit = READ_ONCE(sk->sk_rcvbuf);
 	limit += (limit >> 1) + 64 * 1024;
 	limit = min_t(u64, limit, UINT_MAX);
-	if (msk->backlog_len > limit && !__mptcp_check_fallback(msk)) {
+	if (msk->backlog_len > limit && !__mptcp_check_fallback(msk) &&
+	    msk->backlog_len > mptcp_max_rcvbuf(sk)) {
 		__MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_BACKLOGDROP);
 		kfree_skb_reason(skb, SKB_DROP_REASON_SOCKET_BACKLOG);
 		return;

-- 
2.55.0

