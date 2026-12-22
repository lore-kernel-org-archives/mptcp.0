Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943348;
	b=bTk2tUGiZNrX8N4bQ64YS83dOqXotWAgtGqR7mxU3O9f2ZT0MDyjGCUswTi7LwokAB5S
	 JV21KOiSQSIA10VXeU9A0/4+EZQ59WmqG0c1o/Ich6ypZ4fLqQwVt5fwGJtPRll0iPaQT
	 NrmD8WTfjJfRxeVrnn2YKCM0PRrypvhX+nctNugu7PKMoLFVQcLbDqLmfvR0iXwNMApHV
	 siU6gqDM+jbRJUnEBJ/ABsvSUuPCo+kZdRJ8/U+FIM/H9Tnh1BnKT76twn5dm9TxXBzir
	 1XmAXtSFqxJ/5l9xR4mmFvKheHKIISZXG//chUcWrw4WlgQkrAeizH9fq8ZVGNgL2NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943348;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=s4G70RpPJJf5RSxtd9ZmsJomLCPvFXblODn5vcKADf4=;
	b=i7uonm2ObtleVeMEsnd3oH/2ua6nzA902UCW29OqqGy9ZyqPEJM5+2m3mW438BPaRruJ
	 stG7tsMr7ZwcdHKrKyXIDfJrIme4zefQ6NofCM5PMZmlq5hhH2O5G7h3YHwq6Cvwb1xuN
	 1KN9fbUDGF5Gw3Nf5EqDkVNBXKJTl1OgTojazlFKM7dURzW3DLY1bcxjy+EzxXR0FJJ08
	 DyiVOTEPEo4UP6mck+JugsCgLCzg0Yj8uxI0/hzM35mJKFwhvpre7l1GjXlu9jmphpfjx
	 D/+VDnucqTI1dlFzmwSwhx4GaSfpZ1SsjZiTJZJFYmPtc3PYsp6OLVlwonmN3Wpr6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnSM5MbX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09C7606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnSM5MbX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16B271F008B4;
	Tue, 22 Dec 2026 12:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943348;
	bh=s4G70RpPJJf5RSxtd9ZmsJomLCPvFXblODn5vcKADf4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LnSM5MbXap4rqM3j4bAZfMLUc6sA68RoFps1nL/3tdM2WirsEKQdhsF4kyIAFqGPJ
	 Ho50l83Y/iHTn3V+uleIzInREjts7uRtQOt4QyEtiqSraZTzBp7vMBfZtsBCA5Ruu7
	 gt9sTz1XU9lkBt7V29f17MuBWiDPsMtElapFgi3UZuASBrIRsXgsSujShXRko/0dYL
	 ywOOnIZEa+0z5IVGOmmCmWNKV93agjT1NwHUyNYHqKx84+HX5aRF4ZbHfLakW6uaKH
	 /6oNB51h8g3V4+Ah2eBpsDecYrC7vlVxxU/wkeF8gTpZ7ZJqFBB1pCSsPCRx4akJVa
	 Uz12/dM7y/9hw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 13:41:35 +0100
Subject: [PATCH mptcp-net 08/13] mptcp: close subflows closed while in the
 join list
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
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-8-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2623; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Xt+GViPbJLNnIWFIYbTz06nmb729GE998PUDZuEuk48=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1CtTmcUurVTPVeqmrhTQFXY7TfrJUy9z3GePl7/mRB
 xaEK93tKGVhEONikBVTZJFui8yf+byKt8TLzwJmDisTyBAGLk4BmIjVXkaG1WG1N77Ozft6U9uF
 Q2lC36H2JZtKq81b3XeyH9sUWGe+h5HhiIZAFX/v/YWVjN6ehVcnHP/uop564pv8erFttz236XW
 yAQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

If a passive MP_JOIN subflow gets established while the MPTCP socket is
owned by the user, it is added to a list, flushed when the socket is
released. If this subflow is closed in between, e.g. reset by the peer,
the worker is scheduled to close it. But if the worker is the owner of
the MPTCP socket, it can process this event before the flush, without
seeing this subflow: it is then not closed, until another subflow is.

This subflow is then still counted by the path manager. If the other
subflows had been closed before, the close timeout is also stopped when
this one is added: the connection is then kept without usable subflow,
until the application closes it.

To fix this, schedule the worker again when such a subflow is added, as
done when a subflow is closed, but also when it is refused: the reset is
then skipped.

This issue has been found by an AI code review agent, while reviewing
other patches, and confirmed with a debug patch keeping the worker busy
once, and a Packetdrill script: in the meantime, an MP_JOIN subflow is
established, then reset. Without this patch, it was still counted:

  mpj_join_list_reset.pkt:33: error executing `ss -HMni | grep -q "subflows:" && exit 1 || exit 0` command: non-zero status 1

Fixes: 3e5014909b56 ("mptcp: cleanup MPJ subflow list handling")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Since v4: new, for an issue found by a review agent
---
 net/mptcp/protocol.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index a309ca83c2cb..ea68d63644de 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1120,6 +1120,7 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
 {
 	struct mptcp_subflow_context *tmp, *subflow;
 	struct mptcp_sock *msk = mptcp_sk(sk);
+	bool closed = false;
 
 	list_for_each_entry_safe(subflow, tmp, join_list, node) {
 		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
@@ -1128,8 +1129,14 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
 		list_move_tail(&subflow->node, &msk->conn_list);
 		if (!__mptcp_finish_join(msk, ssk))
 			mptcp_subflow_reset(ssk);
+		if ((1 << ssk->sk_state) & (TCPF_CLOSE | TCPF_CLOSE_WAIT))
+			closed = true;
 		unlock_sock_fast(ssk, slow);
 	}
+
+	/* the close event might have been consumed while it was queued */
+	if (closed && !test_and_set_bit(MPTCP_WORK_CLOSE_SUBFLOW, &msk->flags))
+		mptcp_schedule_work(sk);
 }
 
 static bool mptcp_rtx_timer_pending(struct sock *sk)

-- 
2.55.0

