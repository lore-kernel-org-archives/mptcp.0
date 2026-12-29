Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586929;
	b=xTTyoGaYQrVfyIQARao3VWR50EFwNgE3S0u3DQWYPqUXLa0N5ocxcJgwdFKbxGhKm0mu
	 tHgou+O4ID3wn5f0YllagTQ/PT82T5zuGyUa9D1cCnCp2F9Ic7NZcEjeX8qlR0nErxURq
	 ZSDhnXOkVcqHk/xUxoo6OaRWBE3EKqjf+fxbBdIWnECCf4pmTfe0P3pGKT/i9Hfe8FRcm
	 Wi/VF2GOj6YOhr0aCL8Gs//tVz/BqUDVS/LrP6nvIA71iou3/aPpNZk8JR6aWZ4xFeAOB
	 4YLeSSgcBqmO+PYJiMpig6V2rvHIn+ltNKaBRgVa9xHWisSVcRw8sagwClnJbnoV4dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586929;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XoxAObOpJ3hFzwt7r9Z4R4EZml6Jd9vtDU6P5jrQtyo=;
	b=y7b4eIwNGFHkykShX27ujsk5cW78PmggShx2XsDO6etGSXeb/ktrIrN6WicVJAprMHF+
	 WT34t76c3doFX/PqMvMQUipC9A9Ezb2zIhjICJlstLcqh02qSV3+A4LbQAIS9b6by6mIj
	 ic2sd+o/ttC4YB2p25aEu8GhvzxsjDWPLkllny+9yO0ARIzKq2nuByVAGR11Qh7S9gE1G
	 m+g4yYtULIGWw/tzXUqvvT5uOm7C3rw0HYUVFPeZ6g36hWM5QQ5xgqRZmuD1xieBAdeQD
	 acmupTbNMcPrBmh6IF/o6eAj5icdw92mW6E8ynjkHLUw7EjIoxz2hcEr7Z1WOUxnyRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlbADPMF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85767606A68A;
	Tue, 29 Dec 2026 23:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlbADPMF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 217B41F000DA;
	Tue, 29 Dec 2026 23:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586929;
	bh=XoxAObOpJ3hFzwt7r9Z4R4EZml6Jd9vtDU6P5jrQtyo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RlbADPMFVuuPgKq3ip9evoXayqAI1Up/Gp1XCsHZ4cD4B1cZoS7nNl04IBd5tvpt4
	 HHfUg1gw/u/QMxNrjaMVqnTkuH+cQ1pKZZ3xLXodFATm1WHOpVc3gMYp3qFSpkwRrx
	 Xl5PYhT7GCWxPYrtKljTADAG3sNo6XLOAz5qna8nqZw2Zc30S1QYTq193evU4UFSHY
	 iT+UVh9xkzpIq59792KYlfVC5+JFtgZUnJL6uQdijYIZNKvWXpE5lz79sJ58a0dQ/U
	 nhOdtGagzLYtqnVtvCG2cA5FMC4qJbs8MAo2JXp6NZMqufKBfp/keRBdjgN9sEcVOS
	 FO1BFLBskZstw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 00:28:14 +0100
Subject: [PATCH net 06/11] mptcp: close subflows closed while in the join
 list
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
Message-Id: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-6-ab56669a26ee@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3260; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=ksJDhP9pG7xHaL9QWO0H9eCBy1dpdk5BhREVozw5erA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNnCTqV7HMW9j19H66Wmb/D5UUg/qiuKIToW5blk79M
 9/6V25LRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEQkuBgZVnKpMlTeXTR7anfR
 1kOlC4/eejh/aXpPdPOfQuNlq//tPcrwz0brnm2Rw9L5U6p6jkjK7lojarHA+fZtofW1G1UW5B7
 4wQoA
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
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: a subflow in TCP_CLOSE_WAIT with an incomplete mapping is still
not closed when the checksums are used. This is not new, and only a
misbehaving peer can cause that, on its own subflow.

Note: an MP_JOIN queued while the worker is handling an MP_FASTCLOSE is
refused, and reset, but it is only removed from the list when the
application closes the MPTCP socket. This is harmless: the connection is
already closed.

Note: "mptcp: drop an empty FIN received with a DATA_FIN" is going to be
sent to -net later. It fixes get_mapping_status(), keeping an empty FIN
with a DATA_FIN in the receive queue: the subflow is then not closed
after a reset.
---
 net/mptcp/protocol.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 4e6cb43b234b..23bed4a200b0 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1083,6 +1083,7 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
 {
 	struct mptcp_subflow_context *tmp, *subflow;
 	struct mptcp_sock *msk = mptcp_sk(sk);
+	bool closed = false;
 
 	list_for_each_entry_safe(subflow, tmp, join_list, node) {
 		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
@@ -1091,8 +1092,14 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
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

