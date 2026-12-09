Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819381;
	b=x38tWOA2GqEsNFiR1Kdxa4YJ82tGTNeCBdCA71dGLmQ9jM3PyC+4+gIQhYVuap2Ck7yo
	 2YP0fu6+YF3Jlov5lai+yTp6C6Cw+GtGzo9dShMTtuEhNpPMxYPaHGD/sFKR+VgRKPjPB
	 TN4kqcn/OHGRtL2+KdaCHk1Q27AonST28HA2tBYS2KA/yB5GD0hWKbo84OoA1lwqiwp0M
	 z950x5Y5EX9Gpw4H1xMWUqym4zIz3oyAQfwNP9SqOjRzL+5+O7KX04KVdZcZyQckp+ibq
	 GG7JHhSoptiWRHognGqQYUfj3kRKMfnoRTqT34OBvTiIfGgujlGLy8JWE28rrOxlQ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819381;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fxPChS+MmhwuWAfYAojMxPxACEjlO3xStIWEPmSL8SA=;
	b=F/uxOTyFOMiiRqt98PyhIburVDPHsn78hfBmJzKioQzqVY2+xk2a5UyrFgDPaD6Xopru
	 oTSK62KE3jXZBNdseol5q4UzlqNXJ2oVvIwWHRGf2+RqL4gwONYveMqJGc04p7k05DZZf
	 SDLB3WXDSoV8p0knZmytFYW75h8HeQzCuMB9uhWpEyFXdruq8npBVeJXlfcY0H1lKoVie
	 4UVDqgrH17soNdbmmIGqpxGzYHnxNbv21t5SXwDcMTqIeJFDGxAudcWKEnWxhl24eu0cx
	 Xu8cWnbomLr+vLGk2X7Ctm2EoysG7H0iVSJLs3UCXlsvQ86TNTQyM+qiqn2P7nJNpfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avfBq58c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8204C606A32D;
	Wed,  9 Dec 2026 12:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avfBq58c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 432941F0092B;
	Wed,  9 Dec 2026 12:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819381;
	bh=fxPChS+MmhwuWAfYAojMxPxACEjlO3xStIWEPmSL8SA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=avfBq58cI+N+21EfMsqfJOWyzCHEP3ufzKIBRmQHQ6z28RmKPcPXWKg4x459c4xef
	 ky+z/yE8LBBcGlCHQ7c60IsNbalgFrjjY1z4p0Y7hVLtK3sRUTZMsSEI/FILD5h2w2
	 1wFsnTrHaBTdKdcMdbBK7rA71ZX2+Y2g1Bmr0VCJ0TFdM/0ypyUX3SYMaSa4FaQmbv
	 Jn9qcGk6qjNdE+Lc20TxhR69L3c9CEFwNJnI3kZVc1JNPnACayQX5pegQiBBpGQKb8
	 cu4BDrrabGrMxUC7cX5jdxz+rEASkKcflRd6ujzgyVaoR1+jBepV3T8pFqRYCl+vHb
	 b5a8BuUolBcTw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 09 Dec 2026 13:28:52 +0100
Subject: [PATCH net 6/9] mptcp: send the infinite map in a single segment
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
Message-Id: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-6-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3434; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=0QLcMJtjDT1zyIaVVwnS2KXN2VEqocK5feCfwUQfs4M=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIlPec6sTU9POsyP85f+9J8jd1zTokY9FbOPvzwAINjz
 hb+oh+bOkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACbC8Jnhn2FntEPBZSe59OsS
 Jyes4pzuePrNpPuq55Omm5zp3GFssIzhv+cRqfNWX7aJHp4u33ma9d/zBc6pf+7vPzz52WrDKpY
 TDUwA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

After an MP_FAIL with a single subflow, mptcp_sendmsg_frag() puts the
infinite mapping on the next skb with new data, then falls back to TCP.
This skb can be bigger than one MSS: it is sized with the size goal
computed before the fallback, from an MSS reserving the space for the
DSS option.
After the fallback, this space is no longer reserved when the MSS is
computed, but this skb still carries a DSS option, which is copied to
each of its segments: with the new MSS, they are bigger than the MTU.

The new MSS is used for the next transmissions, e.g. when only a part of
the skb can be sent at first, or for a retransmission, and it can also
be used for the first one, when more data is pushed in the same batch.
The IP layer drops such segments, as DF is set, and sends an ICMP
"Fragmentation Needed" to the local host, which doesn't change the PMTU:
the transfer stalls.

This issue was causing the "Infinite map" subtest from mptcp_join.sh to
be flaky, with the client counting these ICMPs as OutOfWindowIcmps, and
its subflow stuck with unsent data:

  copyfd_io_poll: poll timed out (events: POLLIN 1, POLLOUT 0)
  (...)
    TcpExtOutOfWindowIcmps          134
  (...)
  tcp FIN-WAIT-1 (...) timer:(persist,21sec,7) (...) notsent:98333 (...)
  (...)
        infi rx server       [FAIL] got 0 infinite map[s] RX expected 1

The root cause has been confirmed with a Packetdrill script, a variant
of the new dss_infinite_map_mss_server.pkt test from the MPTCP
Packetdrill tests, with an MP_FAIL received before any data, and a cwnd
of 1: without this fix, the rest of the infinite mapping, after the
first MSS, was never sent:

  IpFragFails                     2                  0.0
  (...) timer:(persist,305ms,1) (...) cwnd:2 (...) notsent:1564 (...)
  infinite_map_stall-v4.pkt:27: error handling packet: Timed out waiting for packet

To fix this issue, limit the skb carrying the infinite mapping to one
MSS, as computed before the fallback. The segments of this skb can still
be too big if the MSS decreases before it is acked, e.g. after a PMTU
drop, but this is unlikely right after an MP_FAIL, and this connection
would then stall as with a PMTU black hole.

A side effect: when the last unsent skb is bigger than one MSS, the
infinite mapping is now put on a new skb. This unsent skb is then sent
without DSS after the fallback, as it was already the case for the ones
before it, and the peer falls back before receiving the infinite
mapping.

Fixes: 1e39e5a32ad7 ("mptcp: infinite mapping sending")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 79fcebefcea5..c93b3858216e 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1426,6 +1426,12 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	info->mss_now = tcp_send_mss(ssk, &info->size_goal, info->flags);
 	copy = info->size_goal;
 
+	/* After the fallback, the MSS no longer includes the DSS option of the
+	 * infinite mapping: send it in a single segment.
+	 */
+	if (unlikely(mptcp_subflow_ctx(ssk)->send_infinite_map))
+		copy = info->mss_now;
+
 	skb = tcp_write_queue_tail(ssk);
 	if (skb && copy > skb->len) {
 		/* Limit the write to the size available in the

-- 
2.55.0

