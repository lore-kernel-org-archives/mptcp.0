Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485994;
	b=aLUBwYtk5W27cTZCmooIXpnnzAiLXy7/Ri2J9qahJ3448qqBSIweWwgYM9OV20EzCSCO
	 E7NnaBUY6v/nI0uqx2j4sY4Wi8QWcK/ViwZaayCh62GYVMdtvvssHMVdOH5LUh6IdMMUb
	 aU7oD8dO2Ao0gkQmNlIAXnkd/KdMrDPCn0ldjhtgRWO2/fMo5w7M7b2sAa4G7AvMUGWP0
	 SRDrly4jeZ+w1hYcqQJaQT61Xm1do8Z2ZRDHBTtlOenCyLqjpY8zXtcWDwu74t4MLx8cf
	 wEEqxF2cwUaNZ4bleGczH8U5soIR76agKfnGsBVkUUO8a3RL4DiaRm8mweMp4SulQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485994;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+MDz5urcyHS5no7v8u44rlOGXhZmmg+Rjvp045kr71o=;
	b=jwPfpCfFytYo23+Hz2GCECQdY3rmdxdmBz5mWecLayB/8C2Z1uL+v2zQBpV9CXXWsGCr
	 hqAcBIdNdehji+kG13wPc3QsMZl2BGIffN3f/yeivCOOA8g7+qyvzZUu59nE3tySJj14b
	 6F4Cw0rDYecQ9lVEGmyhHzsFKgIk4kdKUoAB7yVGnFjtvtYKbPF/lUDpwQEaOcukA8ZUV
	 WzaawPOV/uR2Y5eVIoVxvXmfmw7/2JAKXV5oEEdM154UOE74HflEEtDfLRJY2yNtkONv9
	 nv0RkhB8GO962rQyphV/SwlBSPN8UW2iMCOSkrXWkj1eWCHUXAMgATyIaZI1DS9Ni8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kB+rLC+V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BDB606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kB+rLC+V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4151F000D9;
	Mon, 28 Dec 2026 19:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485994;
	bh=+MDz5urcyHS5no7v8u44rlOGXhZmmg+Rjvp045kr71o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kB+rLC+VbNHRd+EIirnZy+tjayspiQ8HswNr0/Dkv96trq1uaZYcOxKvxZPV0LOyW
	 9p69OAUQ1F+WCB6HFbiCsUHHZQ6hNyc4TRzk0huiAGx32TdUKSmoPVkQi7VVyXl/81
	 V+Qg7wHZWoYRGrT55ruG/m+R88rIx59aevVWBuEI8BUNGjFuaZYwspBntq1dXKm+07
	 qUiDczLoJtGVOmeMuCKg4Ael87wMhxaVWFimGRf9bo7XMM1ybcXz88HaORdKX1xkUB
	 67i2Om/rg5zft+MH98Seb7lFx3+KVV1kPxdejcpmeN0G434lD9cIKugouA/eN3IIwa
	 S6YMU1DVTr7CA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:52 +0100
Subject: [PATCH mptcp-net v4 10/19] mptcp: close subflows closed while in
 the join list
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-10-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3333; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=wf/+5buDkPs6o7biIMui1vftFrBYPdlHZarLE25PgKI=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtt/wf598d8+Hii9MJ2u2RqXI+mfWnt7YyN7lpc4ku
 c62oXlNRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEQeXGFkuLby4cRje+7b63oZ
 Zwg/vvX/wapX63+dOy7wtMv9QFXPtbUM/9NSTTPqH93l+lV78u0mc+64wuSetTP+fjisn7No41Z
 pIWYA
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

Note (Clashiko): a subflow in TCP_CLOSE_WAIT with an incomplete mapping
is still not closed when the checksums are used. This is not new, and
only a misbehaving peer can cause that, on its own subflow.

Note (Clashiko): an MP_JOIN queued while the worker is handling an
MP_FASTCLOSE is refused, and reset, but it is only removed from the list
when the application closes the MPTCP socket. This is harmless: the
connection is already closed.

Note (Clashiko): a subflow is not closed either when it got a DATA_FIN
in an empty FIN before being reset, because this FIN stays in its
receive queue. This is not new, and fixed by "mptcp: drop an empty FIN
received with a DATA_FIN", to be sent later.
---
 net/mptcp/protocol.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 72fb5433a44f..de1897928a2b 100644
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

