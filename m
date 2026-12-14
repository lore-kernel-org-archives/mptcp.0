Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274088;
	b=lyDWVpT0OywrWmNwPQche4KK07iq4kXPYcfMkb5I4eFbALH52v1LVVs+k8j8SGUMvc3G
	 19TN/bSzixRt5RD5jAtIDRYfR2rA0QPeI08Q2Rkx8/o53yaaIUT412ycdhotAWdGOKCEs
	 f73ZXIOveZSVEIPgdhVdOZDWZhWdp576z3bG8Yyaj0LOaRkwSJE65X9gz9BYidybdwRrr
	 qGi2w7tU6KqwebHu8ZIVl4RcLFBK2WFL/G6m6EwsBCe2c+HjSvRXKTLlMr+R08NDXRzCT
	 of+IdK6AJvObH/BeNIDgqT4w6Bij9k2yNOEMMaXXtCjTPZYqHOCsW8P2jqyOp8EqMnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274088;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PAtkSFVMPuxHHSGh04kRIoyuqzRQmyibE3NcKtpvY/g=;
	b=40Hxq1/3li65AYCnnwDIwHlb/GwxrNeP6yLuCsKJDwD0778WVIgZM963sHHgVyqoLfgh
	 f80Tw4jKliKXl9+1KQ1AMrx4Zu643CtLi0maiucEwJVbd/IZF+ffWtle+DcnnA9nnNHHw
	 AnQ7Sq51xQEsPA7w6k2dvQGzLcY37g4PRiO61N+G7q6LRNdvsGYB+jsTN9Itdh1Og85pb
	 FGxkcOuoDAXKeZOOBpY80UhrEZsU17bLyiLUHULh3vHZYViLqxglWAKVoncMmohshq+mH
	 vI5uJvC3hruSgS2zEyHUIPtKxBTZBgkUqUaFxWDPodYr3M7SujbU2qGpY13KGojXtDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUOn3LGb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34ADE606A31D;
	Mon, 14 Dec 2026 18:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUOn3LGb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E011F00936;
	Mon, 14 Dec 2026 18:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274088;
	bh=PAtkSFVMPuxHHSGh04kRIoyuqzRQmyibE3NcKtpvY/g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cUOn3LGbvMh62W6QrBcZtfEpPspqAWTK3aHsV2tojtJuf4UwaX5XpRH5E2rJ/hrxR
	 V/zCoGh5ETuAjOmO1+vlzEJQ4RXJsK1C5jOFNOAnLIR24b27ilLFB/UBJlPrlsMq+n
	 T02ac1fJ0Owr2RmGZlWaRQH1tO43r8zdcgC5p32K3C7vEA+QyFey4by6Qr/DMffxBi
	 GfUfYcU8PWKJEVnZ6lZ3kPHlyes0v18JBLFmNncDG+CbuPrkqhk29tJE3IfKa9WZI+
	 QwGCkGje3MoETND/boeOC8S4yFRpsl3zzmdwZ/n+1l4utEwQQD98kHsY5zwDEhoDdP
	 hytO4xZH5l11w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:13 +0100
Subject: [PATCH net-next 03/13] mptcp: no fastclose reset from SYN_SENT
 subflows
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
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-3-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2055; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=VvKSJ8BUAVyUel4EhJuKlub2Cb884TDTiZ6duMGd3zk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLC/vF96xrvnIlNYbSt6/Lht4T/ERMFihG3h0P/unE
 7UnlCcVdJSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExk8x6G/24s3xin6u+8LTPn
 pu/V1m+8Wl89u5gL0yb5xc5jV99p+Izhv4eh5N5tt+9N+lUz47j11PKAFK/Jzz4oXNlaYGV3kFs
 skQ8A
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

mptcp_do_fastclose() sends a reset with an MP_FASTCLOSE on each subflow
not in LISTEN or CLOSE, also on the ones in SYN_SENT, while TCP sends no
reset in this state, see tcp_need_reset() used by tcp_disconnect(). On a
disconnect in SYN_SENT, e.g. with connect(AF_UNSPEC), an MPTCP client
then sends a reset with an MP_FASTCLOSE carrying an unknown key, 0. With
TCP_FASTOPEN_CONNECT, this reset is even sent before any SYN.

Before the commit below, these resets were sent by tcp_disconnect(), so
not in SYN_SENT. Skip them again in this state, as TCP does, but move
the subflow to TCP_CLOSE at once, as tcp_disconnect() does: a SYN-ACK
received before the end of the close cannot complete the connection, and
a later one gets a reset from the stack.

This issue has been found by an AI code review agent, while reviewing
"mptcp: clear DEFER_CONNECT on disconnect", and confirmed with a new
Packetdrill test: a disconnect in SYN_SENT, then the SYN-ACK. Without
this patch, a reset with MPTCP options was sent at the disconnect,
before the one replying to the SYN-ACK:

  disconnect_in_syn_sent.pkt:16: error handling packet: live packet field ipv4_total_length: expected: 40 (0x28) vs actual: 56 (0x38)

Fixes: ae155060247b ("mptcp: fix duplicate reset on fastclose")
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index bc1f85cd0bf5..25d58e8a0e95 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3204,6 +3204,12 @@ static void mptcp_do_fastclose(struct sock *sk)
 
 		subflow->send_fastclose = 1;
 
+		/* no reset in SYN_SENT, but a close at once, as TCP does */
+		if (ssk->sk_state == TCP_SYN_SENT) {
+			tcp_set_state(ssk, TCP_CLOSE);
+			goto unlock;
+		}
+
 		/* Initialize rcv_mss to TCP_MIN_MSS to avoid division by 0
 		 * issue in __tcp_select_window(), see tcp_disconnect().
 		 */

-- 
2.55.0

