Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201494;
	b=dvF1dFKS3Eg/s0m/pDUGRTsM+/c1qIM7Rsk9fw3ntZN5e0JltcgHk0C4WqTDqgnMlJrK
	 3o7zeBnD+bZdkb57wX2nYEndmAv5/t73Gn9IJSYJFpVZs4gHc6yBH62Sr88P43mZUg2Nr
	 hMQRtUE2aid8dFmpleoyr+JWteXAmj1pSwULQm2ZCVGaeKaFkNajz4Ubzql/JjI7eAAlq
	 aoi3RHzFIHC2Yy1pOa8H8Iz4x7MAEM+P1dqg/n2iybHnsufeP52Hn1txb2gPwfzDCAvpu
	 9G/vTKcwco7rQMn/Qp6J8qUtUXU+6w4ea/D3dA+/nRysf6v3v09xPjdIhIfMPiNkYjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201494;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kQCcnc3buyEv6jxrZtd+bKjq39a8WFTAlvkV1pdr5QM=;
	b=kSkdfGAxToobJWT4upax17nk2c2kBFLFJIjBnZCI0OYCA6ptEp3x5DPmIJ135n6WRWFD
	 bUKHuEQlBcFYWU2XKCwTM/1Atzj2QsQ8C31twVDg+vW00G+EXiLHvqsKLmvsBMoI4xzbf
	 XtwkBOKeNY0UPioJUxkT3RkbRbpi39W08y75h73VNUKqV8QdAk21IhnXmh5RYYuDsvm7j
	 P/gb9PkcPsV9U3nvpvkVPhw58KMOcGad0bObhu34olJrddGm3HDE9xUnhyH8EORUyqFk7
	 bdlgUSZqVjG2WQaQu343oFzGZdZcDG66NauNWOju65VZkpt8nviz6JKhZ9T2XkfbPUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QW13jU/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151EF606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QW13jU/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AC351F000DB;
	Fri, 25 Dec 2026 12:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201493;
	bh=kQCcnc3buyEv6jxrZtd+bKjq39a8WFTAlvkV1pdr5QM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QW13jU/JIZSz6WMgpOnvC74OhLgNKfz0U/G2m7izRJ2aXyMaWWVOEcjwNmqSj2V8h
	 /lm8QZKtPLZYjbEt4damsvsdj3xSZG0e7mEXPupUXTmvT2ehYSMJ+e/O4xBfotxsyU
	 s323DaXRggY1Oz0XwqQr+WmF8qOwDW2QmPIy2Zcvl6eb+4HyBIbLKCpuhfOtsc3dvM
	 8WIRCrzd6weD1N8jY7pLOBPybAsWfM/mdE//kV1+Y/Wdu6jJggcG+hP/JMQEfi01Rn
	 sUaSC/VfZS8j9yEvbogQg8jE77Y5WdYCwU/XdyunqYsdrkST7DTwdyEZlHKNQJjw23
	 11dh8zzaV44yA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:14 +0100
Subject: [PATCH mptcp-net v3 10/19] mptcp: close subflows closed while in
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-10-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3074; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=6VGyCrgKGfNL9lRyuIIjNFrmTiYFE8UqGx0P6DKlraE=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1Epqz/CZJtWiu6q3yz2GfEX+4plc/Rf7Jgt7HJWE31
 P29cpo6SlkYxLgYZMUUWaTbIvNnPq/iLfHys4CZw8oEMoSBi1MAJnI2hpHh6dRtRl9ytrRxpSad
 +yH2+PXGXNktcyqPmyduOpmxmyEojuF/wisr226OHece1bu7uDgwv2tlib8ftWXbBe5j/XmcfRe
 4AQ==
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

