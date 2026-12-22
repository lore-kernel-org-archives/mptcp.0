Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943348;
	b=V/I2B2Yrsnbnvrl2Nny7mWfgVoVJ14OAcpIXePAwOOOIfG3uxkrcMjbreIjKuL++V7uQ
	 yqW2+EWH4d0tBl5PX4dCQu0dxjw/OrkJiaaFjmaIRUKUlqidVJkEWln5OFNU0TyaxdZpl
	 l9X/effn2DnlSE98zUKaS5eidU2q0ePx4UUWn2RlTOOyZKIJhxzU8c1bn8GckrC7+2T3V
	 Kj1OZ01u8vSXKMvHUXsA8YmcF3SLZKgRkFJERpOHFynnerp0H644COq5lQPN0oU5Oqctz
	 wDK8MQaUILq1FvX2jUdg3U8xoCKGL6JmlOglM+zrhd5JVSonUAGbTHqaSSEnME2mbXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943348;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9qenskwcw6R6zcbgNf46FKRzyUeDHGy+jIgHoUG8yzM=;
	b=Xaqa3+Qem6WcQnU9b9s3W9hRGiogwPikDnxaAfKdc5O5q0X5sjmWzrJsEjrZbUnDt2ah
	 IniSik+FVKZV1S91pe6e9mPL0x0XtKMbchIi0CO9C28xS1u3EMOYwHF6rrVv0+FaOmz3l
	 1lFoffhbjJ/ROLoG9am95P3NqFPgIJEoCuQkRItysLTp+bPDYufIdT04gaVfSi7wWrI6c
	 drTADz+KOkWqMTFw6eFtYyQzxBSiC8Q5yCQpqT70y9Bu0VW913JPUSDJmZleNTyHx9fL4
	 6nN1JGxoz2eKfpUz306GrTdZSjMiz9gl0a7LjHzj3oLNQAOD50Erjihp9ET/Bnsio3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPMzi74a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2237606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPMzi74a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A5261F000D9;
	Tue, 22 Dec 2026 12:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943347;
	bh=9qenskwcw6R6zcbgNf46FKRzyUeDHGy+jIgHoUG8yzM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TPMzi74aa4RnVuckYykuNPMCdDLjltFvLdYIjxieNpC7MyD9YGWEF2axD9AU4ih74
	 E5Ne5Vmq/5BA3Q7eN9EApoYcgfmH/byN/fEnWnd9iACmmG+f6M8/a5EH1IWItnRMWo
	 G9+0oKxi7woxfnjUYX/ceLmxYbqXKtnjbURrT/Zxf21VmrimAVOrXOy5m/6Etn5GLN
	 fJ7IKo7aQZ3lZleWhqyzxcGo13piP8m4kr8ECfJK6PoNESlsjnYLDaPIQvyjjnNp9o
	 fvR4pVqVhmpmrzPh6ELXJjY2GTYzhsyFL/hGa6Uodq2pdvEgjxp/0rpjzd3MKxkjMw
	 GXyVOK2wu4Mfw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 13:41:34 +0100
Subject: [PATCH mptcp-net 07/13] mptcp: close the subflows from the join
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
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-7-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3369; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Ac0I4w4BMAB9qFckrrm+U5UZgdWw9CdUJ96OqAJOKYI=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1ClQrFh1iefNjs9HmtzWXT/604XHuSQz/XFy65qH/7
 Emb3zk97ShlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZjI43MM/x1dFzvqPZI29583
 h1fG8kAke3s6N++0oHyLMo4Vp1MXyjL8Tw335Fh9/8kOVqFFa6oSilnqwxr3fCiQ382R8eDZLeV
 SVgA=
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
---
 net/mptcp/protocol.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 40fd5c8e83dc..a309ca83c2cb 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3855,11 +3855,17 @@ static void mptcp_destroy_common(struct mptcp_sock *msk)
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

