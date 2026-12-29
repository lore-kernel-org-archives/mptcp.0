Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586924;
	b=P53bB+0q1QvldKJW9sERtsMFCu6Modq8lDGbQyB+2bOa/Bpv19dytaBJheD68wTmb2S0
	 imVg+oY/QT7ebvI4ztI5b+vDS/wQpShVFZY1VwH7CM1ZmrRttAvza2OzZ2VCa5po/2Js5
	 QyRW7D6g8F4duFsa49Jx+/1sDfVWwxI0T+aME/BoBIFzOwMAyNbQSCBMMW0bxVBcF8eY3
	 Vtrs0Dry7QS1OQVIaCzL6B1e+Dh1rY8cElSz8fbR6l3AKWsEhL78b/pCRwj98VOdZ02KG
	 +gTj22/80OVaYuCEAYHCcSXT9NgahnsQuQenU6s7HL0nQ/8tbDPc8Vl4IpFDathPD9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586924;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AOUpEmVcHQO4IYgxYTBZi/zEelyTuGki7w1SiESCFBE=;
	b=vu4YttPin+yb4T/20QS5MnAopWyCYEDhJab8Kh2Eb5sASdZYZgGfT/e9duxkw0WWnXPe
	 syNyMZrLCEtwTzV0bsAh8cAg4sAgqsJXH21dfKFNoZX2t9bevs5uvbXALjJ3hzj5s4dzh
	 t0K7P9fDut39DWBjQfywTj3jdICH659FrN2WSd6Bj7bzqZalcN4fht0oi/bTU8HV0vTmF
	 1nEgFf2X8iiFt0GlIr6ytAOCh+NnRXl8+1k9VizqO08IGtOgtrQ3FpJRrTse+xncknoN+
	 zRcLSzGoZZWHLIjDmGHPEdu48GvdNgkUfqPXbkbmlKuOm3viFdNSAUMnD8pNip/uYSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0TOTW1M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7706C606A689;
	Tue, 29 Dec 2026 23:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0TOTW1M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0E6F1F000DA;
	Tue, 29 Dec 2026 23:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586924;
	bh=AOUpEmVcHQO4IYgxYTBZi/zEelyTuGki7w1SiESCFBE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=d0TOTW1MYf3nxpuYgDAqCQ3qaF6lbcULMH35VE0lgk7mxaDoh0hOFFXkt2HsNAdcS
	 zerqUac1qGYebIiuxiZ3mvLMkLeVCEXx2taoxZrv/F1NQzGTIKJg9PpYQg0hRYkDLc
	 ZrJJhLvUmkDCeXZIR3NOE7wzBdsWR0kIPpz4bLAGFS5uqj4F0fnhVgpmPiLXXo+lyt
	 uIninhyyli6oshdZxaL9mU1mJrhJuz8GMlYauB1S0cYsCWkisLqp4LYoEf0unzGZzS
	 3zgU0sKFVlI0sOFh9nHTHWZnznSnDJHMJvdbPC9xwfL31UxzdbIaim/X7NUbJ1UM++
	 6Mm0bKJeLqZdQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 00:28:12 +0100
Subject: [PATCH net 04/11] mptcp: keep mapping when flushing the join list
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
Message-Id: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-4-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>, Tao Cui <cuitao@kylinos.cn>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2018; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=BC5NFhFz4uslevSzu3MIZkwqAuG3gpGROwXr6NMeno4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNnMQuKCt/zYzXC3ANqHz6I29SWK642fpNSzRUFVt+/
 Y35Yp3VUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMBGFAEaGg7scAxKuv9VV+HCj
 Zjp3vkgZ49lC1lVls9WenONx0/IyZWTYpCVh8HPNCsnzrNvLfux9n1sx+XvTn8op6ZF7lq5nu6P
 IDgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

If a passive MP_JOIN subflow gets established while the MPTCP socket is
owned by the user, its map_seq is only initialised when the socket is
released. But data can be received in between: if a mapping is partially
received at that time, its data sequence number is modified. The next
segment with the same DSS option is then considered as invalid, and the
subflow is reset. If the DSS option is not repeated, the next data is
handled as if it was at another position in the stream.

To fix this, do not modify a mapping in use.

This issue has been found by an AI code review agent, while reviewing
the previous commit, and confirmed with a debug patch keeping the MPTCP
socket locked in recvmsg(), and a Packetdrill script: in the meantime,
an MP_JOIN subflow is established, and the first half of a mapping is
received on it. Without this patch, the subflow was reset when receiving
the second half:

  mpj_join_list_partial_map.pkt:34: error handling packet: live packet field tcp_rst: expected: 0 (0x0) vs actual: 1 (0x1)

Fixes: 55b47ca7d808 ("mptcp: fix active subflow finalization")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index ee6710348ab0..dad2e02978cd 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1047,7 +1047,9 @@ void mptcp_data_ready(struct sock *sk, struct sock *ssk)
 
 static void mptcp_subflow_joined(struct mptcp_sock *msk, struct sock *ssk)
 {
-	mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
+	/* some data can already be mapped if the join has been deferred */
+	if (!mptcp_subflow_ctx(ssk)->map_valid)
+		mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
 	msk->allow_infinite_fallback = false;
 	/* an active join is added once fully established, see options.c */
 	if (!mptcp_subflow_ctx(ssk)->request_join)

-- 
2.55.0

