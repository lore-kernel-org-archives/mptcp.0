Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201493;
	b=xypZPT/bJsesf0WfoDe4kqSDBBkyJ3bGd3V+LENvC9uc25o1LBC/upx689J3S79fjkF2
	 abneOD6LPn2r+8bfWDRn0K/zb33OnbiDKOSJFOIRTJ4Aw4qt0RzduXvA3Y4Ce/g5XsZj7
	 MUIHZ2d34xn+rKbgR/CqiM7wS4WdQWVrFVkVtcF21+1Cql+wxBptlisJtPQ4SIOjpa91Z
	 sbtRDtSuGjUfjAJlHSq7BbvEr8jtwOHA8OSAZlYzgePRo7ejLvMJwO8iH79Nlg+iIqmTb
	 WqzuOlu9ZTU143Qtfe9h88rXnAyWvA6CGCsf1h8cHOJvSAbO6o7d87m6YPl+M5UXIJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201493;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ricsWRFis9dpGFj1CIX2UIKmcOWe1SxDrhGevhrxO5A=;
	b=22ET91CLpd0vTn4aWM40XLkX18qpF9Rx6cxfmCeCW+I+A5psNK5kY6Vd7u+nx2ldCJT/
	 HANS4MVEEEmPC0udfclxAxYGf47MYJWh4s4BNimepZStMXEcU8lIYaMeXN+gKHh5nzG7d
	 II/CXNLWri2NWeXUWKOsMWbyYPaR6s3Qee59mF1HXmkVQRTfMG2qDdRRO3HQny4ueOn7h
	 C43UuxsmOcpceDmcTxMxGoSYzgK7Z7RuXDJ5GuDnI2dCtLtuq0196JLkXioASUdkdIXmF
	 lOhvXy7oqZvp2NAJQfduJdp8pARIPmECKw9JiRjcLJ3pGLT51yNGbCKX28Zje8FoyYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN7vPPfT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECF2606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN7vPPfT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4263D1F00AC4;
	Fri, 25 Dec 2026 12:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201492;
	bh=ricsWRFis9dpGFj1CIX2UIKmcOWe1SxDrhGevhrxO5A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BN7vPPfT5w2O1HGWiMmCVqOHqqqddcacr9yBnJH7R86MVHNCNkDnIJySI3HXAnqAe
	 y/RlLAQ7XqxiEqtMjOnleAfcwvj7rVsvHtcplM+nWFK8QMUMzOi6mYz+z/5PxmZFM4
	 HnJ/G20k1K3d6Gbz7MSCy5pHD7oChbUlUEzhNW/06b2zDZHvtpIYXV98zK01v7qWcH
	 U+2nuQy2GinC/FDkC08xEajvYznGiAsBUeVTZ1InQ3rd7ALdN5CTYhLvLDlWjNr4+a
	 IobGn0CWP8FiAHDWXUArkpaH1e9hhLCJHqpw38lIvTswfXv9/USFAChunrqehjojf7
	 BQbQ0//YkSB9w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:13 +0100
Subject: [PATCH mptcp-net v3 09/19] mptcp: close the subflows from the join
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-9-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3511; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=TRnRsZsV/SZ5dbJKfkJkoKxSVIsmcrewPzRvvski1Ik=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1EpqD1zMWXzu1TObSj5Mu75rFlwq651w2WCcsuJeLq
 eilYwtLRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwESSfBj+yjn+7dr81vSUb2N7
 qHCPTsWV+F2/7yYtiX/+ZGKJ/OqJzowM2wPkXtxziDt+6XltstFDNltmhSYh5Y/si0p4lSccZP3
 IBAA=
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

