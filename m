Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819371;
	b=ihf9TI/2JHLOPIkOElbpxqhPaY3J1pW6xYMm8D1KImna+HfTw7hVXrsWDRSPG8b36jdW
	 Eeq3cLq+BFvWaXKNtJi0xlCOAtoCxMdDSgBERq/cgDyDGo44YZa6GptSp6prsZTPLMzyt
	 FHSAT6JiD+G5cJqZJ3wROOFINmrdNcpVjlHsdwZg8XbVWppaML7YGXfUbaXrtOns6kNLj
	 zs4QFS6QSNKcAVF64HBk4FZ/XBjXRO6bkJenao3lv8snVjiIax3kMzNwMBZdfbiR+TE9I
	 rMfSmJ7FTBgBprzhW78Z/VJ+Xm1Li2nctBP9cME/htj9qnXVenLx9s9eDIXZUN/Qlbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819371;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YAdW72Et4OXVNPCdgB3FwzeStBkTphUCeJgopS/9zfo=;
	b=o6Mxp0BrHPBDBantTjHvyqPSohvPvLLbQAzETcZiB1d7h5nEpmTvJazEOYNjq78qBy66
	 HPwW4a2/x3f8cOomFJr/4mQ6eOVUNTFXzutYxqxsiqEmhkIHnAKisFPEzVcvgrlDImheS
	 aReJY2EAYmtbXsRmdy+57emi9IGMRByj2SYkwHb/XrxWATkvcku10sLen0jzNydLddh+2
	 w5USrgV1IKpYZMa/ae0xeXZmZhrdfyfJCJyU+xzgo7RLlz3DBguawMVkyOOhjE85r2lrt
	 j4ddtgscnRa2NiU7u+1+CfeM1dZWh0ZJXD0U6iUpIlXk5dejmXMcpqwAz50XwaECUlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXXKwM8J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582BF606A31D;
	Wed,  9 Dec 2026 12:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXXKwM8J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCFBB1F0092B;
	Wed,  9 Dec 2026 12:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819371;
	bh=YAdW72Et4OXVNPCdgB3FwzeStBkTphUCeJgopS/9zfo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lXXKwM8Jusi1+tZ+nWA9wWEDewTobRmmmcJLOhjxd7kRmxLvewN21F4XZOsmmqPNq
	 YTKAf1lFcjJKeAxw6AhZouBpTKkjCqYIlCwb04tBILziUIJf2hxAMKSov2K/wKOsbs
	 cWpkAPXuDN1Dv+NK5d/VIy42YpY87jkrXpE6Bh/rdeUU2UwjS/hHhZzwwQiR1/72xf
	 2bov20UJtpf0H06+rMF2LFcTEg7D/+ZGemuOr15QGJqltQqCUszQvdR2RE2zlWU9NQ
	 K6yknOUEglX3TFRv7b5xEAcxtpgBsFyb0SAGKZAcGlb/6gAwFaDXBV0xjJUlr3+q1X
	 b85KBk2gNYDFA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 09 Dec 2026 13:28:48 +0100
Subject: [PATCH net 2/9] mptcp: reset the subflow on abort after fallback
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
Message-Id: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-2-60e7d20d3bb6@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3393; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=J5NGtjLv0SHvWdB1YnQRPOIYVxXBWP14DAe3c3dEp4g=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIlPaf9L++ds2vd+RUCWv9255ReavomI13wcuVnlQ0W9
 vmz/0yY3FHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjARwY+MDPtaVC0UnyoFhr5b
 fbbzM3/+j4abM5ru6KXKb5Ptc1MQEWP4X7Kl5Ih2sW2YkbVZCBuHud6nQzbNqz6Y2k2wYeE/v/I
 XMwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

After a fallback to TCP, closing an MPTCP socket with unread data did
not reset the connection as TCP does: the data still in the MPTCP send
queue was dropped, and the subflow was closed with a FIN. The peer then
got a truncated stream, followed by EOF, without error.

mptcp_do_fastclose() sends a reset on each subflow, except after a
fallback: send it in this case too. No MPTCP option is added after a
fallback: this is a plain TCP reset. In the other cases using it, with
SO_LINGER set to 0, on disconnect() and when the close timeout of an
orphan expires, the subflow was already reset after a fallback, via
tcp_disconnect(), in most states: the reset is now sent as without a
fallback, also in LAST_ACK or CLOSING, while TCP does not send one there
once everything has been sent.

When a listener is closed, its MPTCP sockets not accepted yet then got a
second reset from tcp_disconnect(), as already without fallback since
the commit below: move their subflow to TCP_CLOSE after the first reset
too, as done for the other subflows. This has been found by an AI code
review agent (Clashiko), and confirmed with Packetdrill, by counting the
resets: two in both cases, one with TCP.

This issue has been found by an AI code review agent, while reviewing
another fix, and confirmed with a new Packetdrill test: an MPTCP client
falls back to TCP, receives data, and closes the socket without reading
it. Without this patch, a FIN was sent instead of a reset:

  v1_connect_tcpfallback_close_unread_data.pkt:19: error handling packet: live packet field tcp_fin: expected: 0 (0x0) vs actual: 1 (0x1)

Fixes: ae155060247b ("mptcp: fix duplicate reset on fastclose")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index c866fcb72ad0..5493f8ec7f31 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2674,6 +2674,10 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 		subflow->lent_mem_frag = 0;
 	}
 
+	/* also before accept(), not to reset again in inet_child_forget() */
+	if (subflow->send_fastclose && ssk->sk_state != TCP_CLOSE)
+		tcp_set_state(ssk, TCP_CLOSE);
+
 	/* If the first subflow moved to a close state before accept, e.g. due
 	 * to an incoming reset or listener shutdown, the subflow socket is
 	 * already deleted by inet_child_forget() and the mptcp socket can't
@@ -2692,9 +2696,6 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 	if (dispose_it)
 		list_del(&subflow->node);
 
-	if (subflow->send_fastclose && ssk->sk_state != TCP_CLOSE)
-		tcp_set_state(ssk, TCP_CLOSE);
-
 	need_push = (flags & MPTCP_CF_PUSH) && __mptcp_retransmit_pending_data(sk);
 	if (!dispose_it) {
 		__mptcp_subflow_disconnect(ssk, subflow, msk->fastclosing);
@@ -3182,10 +3183,7 @@ static void mptcp_do_fastclose(struct sock *sk)
 	mptcp_backlog_purge(sk);
 	msk->fastclosing = 1;
 
-	/* Explicitly send the fastclose reset as need */
-	if (__mptcp_check_fallback(msk))
-		return;
-
+	/* Explicitly send the fastclose reset, a plain one after a fallback */
 	mptcp_for_each_subflow_safe(msk, subflow, tmp) {
 		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
 

-- 
2.55.0

