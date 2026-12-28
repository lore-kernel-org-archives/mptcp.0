Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483925;
	b=gFAX3GBS1G+5u3BJwhB+4Hu8F++OFLCa6VCSFe4RKEaKc3IxXOMU+zBCQq49VgQSRhxP
	 McT4JfuLuhzRjVmScBlzZslDXbpAXSSJkpj8DNJRUFqlQPyMv0CV9TzL7ebHGfRL/KRwS
	 XQJyIAdeHD3bVW0YYfj/kGT4H1Jb+6JkYc8wpWlkM4g4ZiL92BAmP73T+N6b65FtylTR/
	 HneEEYoyUfBkgOxR/j1/P0PBHlL63v4vxQfRaDNpPuOz0C7R4iRWx9z54VVxnZ2LMJH1v
	 aOKkgDqnK16vNolLAO4pbVEq3qxLm5ciB4autIvRB5pzpwQ/o2WrLvQR3tbZRUMrPBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483925;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KFq3jh9VUNBzb+FByqU3Sz8AAPxAjOtH0Y3rb4Kh8S8=;
	b=STWnBhi6E9n4I66ztO3I4TzSq9GAtyCIId914vtnEOCUwYDe7LxETfjh6Nr3SlGjPJhc
	 LlvxLRhWDWb8qgZuEFHHKd6V6OgK2TX5GSfoydUjBhe91evAaN/ogLUcgAQWIdApVFrDq
	 3dnxKBjmnAwX7wHmoXFq1D9MZ66qMliZxhsteeemxkuL/cdODFLJUza83c1eHRuFzTx3h
	 QjcbsUltDpokcLHw9O0WpWw3i4kc1icSo6TYvj+4iEJ90cTz70/XWpW9eh1yRjdxozYie
	 Gv6bjNURKbB2FcEmzGwYWpzkmjsJ9h0KO4LgmJsYK8RCWZ3dbcmogS8IwtQXvIJFUZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcdYX7O+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5618606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 18:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcdYX7O+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 453351F000D9;
	Mon, 28 Dec 2026 18:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798483924;
	bh=KFq3jh9VUNBzb+FByqU3Sz8AAPxAjOtH0Y3rb4Kh8S8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QcdYX7O+HqckVMZ8DFldi9XcQhRhj6LsdxzkFSSViHTg5/xoJLB09We3Bxdlm+Xqx
	 Zuwb0ea95Ba8GQ4EhCv/OBJF0TLs/aTZW2KDmlcXiVA3iI4MbHglLJcWAS87a3Vgf2
	 FCnh+BJhJfS/jVV7Op/2FFCHSuMf+JuDdU+OrFwpXdW0av+d2MVQs88vuCzu/54xS5
	 Km3lRvF3CORit5/A3ze4XmMKERskF8FXSRYlC6Cw0FueA77584vAc7VjEDW8AmObSU
	 bVYYupUpl6Vw0wxhcIeIrlnSS60YBaq2XOoQfERIbTlGuZ2kH4FzzHnAX+nWjLNCnp
	 l/TsXlx4Oqd2g==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 19:51:53 +0100
Subject: [PATCH mptcp-net 3/4] mptcp: fix SO_RCVLOWAT hangs with small skbs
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
Message-Id: <20261228-mptcp-rcv-small-skbs-v1-3-1975cdfb2435@kernel.org>
References: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
In-Reply-To: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3335; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=b2uE80kW4AGA0XZJ5zHd+BTv1RCqNi2aV67Mgmivwug=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKN1p+by/v59V/mh9a9790jHev+RUf/qiidG39v163qy
 n/GN9xyO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACZy7xgjw+3f3dGx53W1u+pu
 1t4278lPmbWAYeGKiH0fpj3TDd9dsJThv+e8YkfdJrHp37c12s7WMmLb0xk/p6BN9/lqVffT8ou
 c2AA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With SO_RCVLOWAT, the reader is only woken up when enough data is
available. With small skbs, the receive buffer can be full before that:
nothing else can be received, the reader is never woken up, and the
connection is stuck.

MPTCP was not supposed to be affected, because it can coalesce the small
skbs. But this is not always possible, and it doesn't always reduce the
memory they use.

Also wake up the reader when the receive buffer is almost full, or when
the announced window has been fully used. This is similar to what is
done with TCP since commit 24adbc1676af ("tcp: fix SO_RCVLOWAT hangs
with fat skbs") and commit 435ccfa894e3 ("tcp: Prevent low rmem stalls
with SO_RCVLOWAT.").

This issue has been observed during the development of another fix, with
a reader using epoll, e.g. with messages of 100 bytes, SO_RCVLOWAT set
to 1 MB, and without SO_RCVBUF. It has then been reproduced with new
Packetdrill tests.

Note for the backports: before commit 1068b48ed108 ("mptcp: Use
tcp_under_memory_pressure() in mptcp_epollin_ready()."), in v6.18, the
memory pressure was checked differently here. tcp_rmem_pressure() also
checks it: the new version of this helper can be used as it is.

Fixes: 5684ab1a0eff ("mptcp: give rcvlowat some love")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Notes:
 - The condition on the window is needed when the MSS is big compared to
   the receive buffer, e.g. with SO_RCVBUF on the loopback interface:
   the window is then closed before the buffer is almost full. TCP
   compares its window with rcv_mss, but there is no such value at the
   MPTCP level.
 - After a fallback to TCP, rcv_wnd_sent is no longer updated: a hang is
   still possible when the MSS is that big. It is fine not to fix this
   corner case here: it is not new, this patch only adds conditions to
   wake up the reader, and it needs a tiny SO_RCVBUF. It has only been
   reproduced with up to 4 KB and a normal MTU, or with up to 32 KB on
   the loopback interface, never with the default buffer. To be improved
   separately, if needed.
 - There might be one early wake-up if the fallback is done during the
   connection, and with MPTFO, before the first DATA_ACK is sent.
---
 net/mptcp/protocol.h | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 0c41ebb0e402..beab71c957a4 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -911,16 +911,15 @@ static inline u64 mptcp_data_avail(const struct mptcp_sock *msk)
 
 static inline bool mptcp_epollin_ready(const struct sock *sk)
 {
-	u64 data_avail = mptcp_data_avail(mptcp_sk(sk));
+	const struct mptcp_sock *msk = mptcp_sk(sk);
+	u64 data_avail = mptcp_data_avail(msk);
 
 	if (!data_avail)
 		return false;
 
-	/* mptcp doesn't have to deal with small skbs in the receive queue,
-	 * as it can always coalesce them
-	 */
-	return (data_avail >= sk->sk_rcvlowat) ||
-		tcp_under_memory_pressure(sk);
+	/* Or no more data can come: buffer almost full, or closed window */
+	return data_avail >= sk->sk_rcvlowat || tcp_rmem_pressure(sk) ||
+	       READ_ONCE(msk->ack_seq) == atomic64_read(&msk->rcv_wnd_sent);
 }
 
 int mptcp_set_rcvlowat(struct sock *sk, int val);

-- 
2.55.0

