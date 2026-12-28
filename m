Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485993;
	b=a+1RuZEFtdXhVS+2jSoYBZ7FJ4Al8i/ewETP4LAYJR9q/e1A7vD8dGVHxDhsLGEFHPCH
	 1ZTK8zbRwPpV6C4VXGGBekIYe3tlec2y9C4NuHP6YsET+lhtumkXHRKCZsqaD5CN+Csk1
	 goFUWkUcyJitbO54cJ+DyOpJSC6FaR3kQIr78BMQznGuLlfEmMbL8m9kew/32HBx1E41H
	 fYZFod6i0++EU+5D+RUIOalAFFhZ/apu0BWTb4PfcjyE1hDMG4TjSoIqpMg/YMbqP2ok8
	 HOjJ22hEF0wKrCYh9JuJHRHZXyBJVETsD1rQK2pLdOnfn+V2IIJ+3OOD45tbJik/wKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485993;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ricsWRFis9dpGFj1CIX2UIKmcOWe1SxDrhGevhrxO5A=;
	b=GslfYHxYM41cjfdDaK/NNVgrTY44Mnd8599RunpKtJIshd5g3A7drIu0fgrKQBLQy3/5
	 ZoCdoXJz/D25zMnvJHe9KFixkgSa+Gcmu3bX2uNqo5cRdu5N02GjVhf3J8HEb8IZawzHp
	 +04bfkVlRE+v8rMXEl8jFNJ4MW51hEyCyvwnOrgUoVnlzhnYOQVq6c+sdeYCKLpokUGBG
	 fIn4liMzwR20CBtW/aTdMdMsK99ahYLowrVmQUewni7dl9phXdSd8wypyBFJ7EEbiNkz5
	 mkqlPuYy6914z60m2w81ZMjQi8McKZqcDHTasUh3mV1V1A+wicFMWpT5ISucNw6BW6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmY0mjzq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C30F606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmY0mjzq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932311F000D9;
	Mon, 28 Dec 2026 19:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485993;
	bh=ricsWRFis9dpGFj1CIX2UIKmcOWe1SxDrhGevhrxO5A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZmY0mjzq2wOcr8+bRkiw6MQOuvEuLO7E6tRrDwYtDrabE9Av0uMC9SOiaUjFXiymZ
	 gK5jemi96Tp6CI9MiLtGwhGnJMRzXGNm2WYhooNSRHBL3V13MD67APyNXxS/IIfr5g
	 SdiCaZKhtb7LK80iixGfaVeor9HM/M7fUu1EiwvwNxD5LsQ6805pXNg3B5kdqzVgpE
	 AqyWauES76UVKF28deMsewBKWGGYlc6HfqUtxvzyaoaZ3XwR5OmLR6QlIY5jJa+gf9
	 Sf+tupqKCIc5H24PvAbWEtyUBw0cUaOBTSDDQDPJTQoty4rBvwQHwHDL7qn6geRwYS
	 +fJ97qfWjDZWw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:51 +0100
Subject: [PATCH mptcp-net v4 09/19] mptcp: close the subflows from the join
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-9-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3511; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=TRnRsZsV/SZ5dbJKfkJkoKxSVIsmcrewPzRvvski1Ik=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtt9oVVHtY5n+9rXEwx1uMot+7hCQ2DW51Pbl+tecZ
 82W5xx63lHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCRr4cZGY4+vJcfyJaoyZnY
 rXP6+l0+dmbm0w8ytOfvOCN3eJ5ARREjw4mLcSx/Xe1vLtjK6dA7v8n+spXXrDmMi25u41pWd8S
 SjwUA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Tao Cui <cuitao@kylinos.cn>

If a passive MP_JOIN subflow gets established while the MPTCP socket is
owned by the user, it is added to a list, flushed when the socket is
released. In case of disconnect, this flush is skipped: the subflow
stays established, and it is leaked with the MPTCP socket.

Similarly, if this socket is closed at that time, e.g. by close() with
unread data, this subflow is only reset by this flush, after the other
subflows have been closed: it is never closed, and leaked too. A peer
can then try to trigger this on purpose.

To fix this, flush this list before closing all the subflows. Nothing
more can be added to it then: since "mptcp: forbid fallback when queuing
an MP_JOIN", the state is checked under the lock protecting this list.
On kernels without this other fix, e.g. v5.15, this check is needed too.

The disconnect case has been reported by Sashiko, and the close() case
found by an AI code review agent, both while reviewing other patches.
Both cases have been confirmed with a debug patch keeping the MPTCP
socket locked in close() and disconnect(), and Packetdrill scripts: in
the meantime, an MP_JOIN subflow is established. Without this patch, the
number of allocated sockets was increasing with each close(), and the
subflow was still established after the disconnect:

  mpj_join_list_disconnect.pkt:29: error executing `test $(ss -Htan state established | wc -l) -eq 0` command: non-zero status 1

Note for the backports: before commit 9d8295960300 ("mptcp: make
mptcp_destroy_common() static"), in v6.19, this function was lower in
the file: the same lines have to be added there.

Fixes: 3e5014909b56 ("mptcp: cleanup MPJ subflow list handling")
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Since v4: new, Tao's patch from
    https://patch.msgid.link/20260904073311.1285024-2-cui.tao@linux.dev
    extended to the close() case found by a review agent: flush the join
    list before closing the subflows, instead of keeping the flag in
    mptcp_disconnect(). New title and commit message.

Note: if an MP_JOIN is refused while a disconnect resets the PM
counters, a warning can still be triggered when decrementing
extra_subflows. This is fixed by "mptcp: pm: tolerate extra_subflows
reset on disconnect", later in this series.

Note (Clashiko): the comment in mptcp_finish_join() is updated by
"mptcp: detach refused MP_JOIN subflows from the socket", next patches.
---
 net/mptcp/protocol.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index fa1e58bd89d6..72fb5433a44f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3861,11 +3861,17 @@ static void mptcp_destroy_common(struct mptcp_sock *msk)
 {
 	struct mptcp_subflow_context *subflow, *tmp;
 	struct sock *sk = (struct sock *)msk;
+	LIST_HEAD(join_list);
 
 	__mptcp_clear_xmit(sk);
 	mptcp_backlog_purge(sk);
 
-	/* join list will be eventually flushed (with rst) at sock lock release time */
+	/* in TCP_CLOSE, nothing more is queued: flush (with rst) and close */
+	mptcp_data_lock(sk);
+	list_splice_init(&msk->join_list, &join_list);
+	mptcp_data_unlock(sk);
+	__mptcp_flush_join_list(sk, &join_list);
+
 	mptcp_for_each_subflow_safe(msk, subflow, tmp)
 		__mptcp_close_ssk(sk, mptcp_subflow_tcp_sock(subflow), subflow, 0);
 

-- 
2.55.0

