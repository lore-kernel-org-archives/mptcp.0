Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353279;
	b=cHe6JzRdPYALf8uQIt4amnzZYitPEGo76EtW1MVAXz2mM56fZunML16QW1SMWjDT5WCn
	 Zb/vM4Un/zSa0Iiq4iboZw3QkDabGYgQsvnqrfhEGn2GsczVqVpPSm4y0ErQ6UL+PEL6n
	 h2lmX4FwTnMa3MBwAaC7AGaRK1HCInIJy2JXi2Z/OLEcChPPtnH+Fh/icdBBQ4fjGD278
	 Nu1GMbxCgd2F834pkO7UbOMjkdzuXt7MyRYovL7eSE/o28WQSMdJPhL2Nqg+rjtb6vV3d
	 kxdLNlOBm7AyT/y2XrpMuR7Rf+QjLStqy7XW0fyDnBBC8KYfjgXAUFaNe/4jwpVR3/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353279;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BKDEzRlYSYHcyImE40ym8D+K6WKaI7wTR4O/scHyqt0=;
	b=j+bg0NWi/jxwjeKxjfvhfnbAOc3ajspKNk2kf/6JDFHeXdQ3sKVZbkUm4TVaZ2bTumXu
	 vyOeAirvbf6Yr4hql0PVAmjnd0UA1cWZho+FENFSQH7jxrSPDtVC6md2F1/5jwGKOJl2f
	 cqQfa9kJlVXlgajqPcIbRt/ieDgk5EEENYiYmU59ziUz3rKwID6yeIhP9iueUhI8tevX7
	 WL2E7/EjoIUdjLzg9J1BRQXCPdNiICZZIw6NV/r3623wMj2f6wmhVrLEHu7Q6Bt7PnJ+v
	 yLk9ofoL2uLzboPZuE20BBWw995tjOrPTeTzb1qwiuPemfMsjjLAKaQjFqq9oTED+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0rWeK4C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFA1606A321;
	Tue, 15 Dec 2026 16:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0rWeK4C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 878231F01565;
	Tue, 15 Dec 2026 16:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353279;
	bh=BKDEzRlYSYHcyImE40ym8D+K6WKaI7wTR4O/scHyqt0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=e0rWeK4C0j0x2H6K5+HKQkKnH6V8N5s7zvb53SwegLIBDhmdDQfAt6hyFmW+Iy/eB
	 NN+ZJHoUoXzrBBPTG5jAZn+ItJ1NTdBK9BdiZVaksPg1nd1SqfkxPgxOab2E2ZjBE3
	 AC5rTeo+btB2qI0Dl81zK0yyBVCpt46sgk2EJVeiHWF4s5sWJALLHv2rqIpQQKVCh7
	 BfzhKj3vZmK4HQ43XiCAZVb6MK9i/1K7W9wpdLRqhEHC3fdvF3ERWz4lPW1n5FrfgH
	 dYSbUz6Uc6KIxiPRF8eTPUpIh/k4B2NLXJajX3l8A0fxWcTxeS2SaKucvQ7gcXh4QC
	 GK6wQF39Tpwyg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 17:47:11 +0100
Subject: [PATCH net 6/9] mptcp: let TCP send orphan data after fallback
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
Message-Id: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-6-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Davide Caratti <dcaratti@redhat.com>, Christoph Paasch <cpaasch@openai.com>, 
 Florian Westphal <fw@strlen.de>, Dmytro Shytyi <dmytro@shytyi.net>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3145; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=vSCU0aMe0CluCHjE/uEejrVmzmhkSPgEUf+RrywW2KY=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIV8zWsBd7+Oq1195PWJL2tUfdmsev9dv3i+zmsKMzq8
 KpLlgwXO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACbipMHwT8klp1jl+NTgv59b
 AgIjJTNrwn9IFl5SzpDtX/pw1Rab+YwM9xdnnHcyO5i+6etpi0lhFiwvJ4VKOn5hPl9w1Uonszi
 NFQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

After a fallback to TCP, once an orphaned MPTCP socket has given all its
data and the FIN to the subflow, the rest of the transfer is in the
hands of TCP. But when the close timeout expired, the subflow was reset,
and the data it still had was lost, e.g. with a peer reading slowly,
while TCP sends it, within the limits set for its orphans.

Close the MPTCP socket without reset in this case: the subflow is then
closed as after a graceful close, and TCP sends the remaining data.
Unless data received after close() has not been read: as in
__mptcp_close(), a reset is then needed. Before checking that, the
subflows stop passing data to the MPTCP socket: what is received later
stays there, and TCP resets when closing them.

This issue has been found by an AI code review agent, while validating a
fix for a similar issue, and confirmed with the reproducer from the
linked GitHub issue, adapted to a fallback: the writer is an MPTCP
client connected to a TCP server. The server got ECONNRESET after its
pause, while it gets everything with a TCP client, and now with an MPTCP
one too.

Fixes: d21f83485518 ("mptcp: use fastclose on more edge scenarios")
Cc: stable@vger.kernel.org
Link: https://github.com/multipath-tcp/mptcp_net-next/issues/647
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: "mptcp: ignore unused backup sf to keep an orphan" is going to be
sent to -net later. It fixes mptcp_orphan_keep(), keeping an orphan
blocked by a closed window because of an idle backup subflow.
---
 net/mptcp/protocol.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 2ac132ea84cd..98467231dbf3 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2957,6 +2957,30 @@ static bool mptcp_orphan_keep(struct sock *sk)
 	return false;
 }
 
+/* On fallback, TCP can send what an orphan gave to the subflow. As in
+ * __mptcp_close(), unread data requires a reset, also in the backlog: stop
+ * passing data to the msk first, TCP resets on what is received later.
+ */
+static bool mptcp_orphan_handover(struct sock *sk)
+{
+	struct mptcp_sock *msk = mptcp_sk(sk);
+	struct mptcp_subflow_context *subflow;
+
+	if (!sock_flag(sk, SOCK_DEAD) || !__mptcp_check_fallback(msk) ||
+	    msk->snd_nxt != msk->write_seq)
+		return false;
+
+	mptcp_for_each_subflow(msk, subflow) {
+		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
+
+		lock_sock(ssk);
+		subflow->closing = 1;
+		release_sock(ssk);
+	}
+
+	return !mptcp_data_avail(msk) && !READ_ONCE(msk->backlog_len);
+}
+
 static void mptcp_check_fastclose(struct mptcp_sock *msk)
 {
 	struct mptcp_subflow_context *subflow, *tmp;
@@ -3301,6 +3325,10 @@ static void mptcp_worker(struct work_struct *work)
 		__mptcp_push_pending(sk, 0);
 	}
 
+	/* TCP will close the subflow, as with its own orphans */
+	if (mptcp_close_tout_expired(sk) && mptcp_orphan_handover(sk))
+		mptcp_set_state(sk, TCP_CLOSE);
+
 	if (mptcp_close_tout_expired(sk)) {
 		struct mptcp_subflow_context *subflow, *tmp;
 

-- 
2.55.0

