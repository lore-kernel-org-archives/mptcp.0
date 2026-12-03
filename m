Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316510;
	b=mQHZWEL9XQ4WSv9Rc9EEIq89OiJgfMemr5QB1N5Us98TqxZFu1V2wCP8J/GHunpOEg3g
	 huvEz8KcQlJWlIfycIUZu4ysouc9sQgqL8QF2cALd+akvic9bvzuuHJ30tuTooo/klpVk
	 oFWbrinhyVX2JB4Bedgsb3fiGss4Hzr6LF4OIwVWD7X8+K5mO8INyjv+IkgbepKMp05Vs
	 1CVAYzpTYwDCBYqf+wqg9MJ4aN3yU4sQetDFzq5ANKBaJc4lq86cp5vlL5HiWYiP9wSAV
	 QBc9PBfCyz4/linYhwXIkz4Iuz2Oz6ApLom9f46mukfiF0ZU1oNgvd5warRvxksHKOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316510;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bzjMWpQoDQ0yDbZ3ao+lbx+p4ZFWHEl0SwVt7EXgFkA=;
	b=tFbEDzTGBZPHBrpSwvB2sIBLxsawAXg1aS9sdT0ymGBZ/B9np9e4DdXQ/BV38UlzLMZK
	 CPV0MQ/I+PoiuEBy4LfFw9bPOjzNZlIDtUFRSZQdv9Aq0abBHeRlFLfOaSQmGQc/IOENA
	 LU0keZPa4BhoWKn95gtsqevgoH9dfuImjXPlgwR6nBf2dPOuNfRn/MHn/Piw3a+7FodSp
	 AAMkozQkAiQG0CA/monitv7SjvDEkwh4XBvvnRHB8slYPP2TO+Vkrkuii/2yz5lidctKz
	 +y9rke4hY16szM51O+oqeyYuXcW/5lvpF/B/Q0GkIsS+67dlx4QoSOTrn0hoXAsFU4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZxQs0hk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493BB606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 16:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZxQs0hk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 884F21F000C1;
	Thu,  3 Dec 2026 16:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316510;
	bh=bzjMWpQoDQ0yDbZ3ao+lbx+p4ZFWHEl0SwVt7EXgFkA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bZxQs0hk8QtAiYc2hKTZNevrLvWqFHbJvE1vI68MYKfjTPRMT4nqqshIBNO5JqcIn
	 DRFp2vzuE4RrQKbA0TzVpnt6WpUhfRF91x8qqQzECjPZOVum8Ck0Ma5TrxPnOVqsIW
	 Qpo6IxcnyOtXXMCvPiNfcnVm+FYrn1AJz3A2GgxaUOT9OQGYHPvSVwLb1WWfPm+l8x
	 1v2IoJ7849u+N75ON5GwAojRtiYW8PuxXsBaCccgwbW/e55lc+WFUAC9MBP+MiSDmr
	 4K3+MnLR6vkLnStQFtfGhbfZ5X/fOcBEyuCKXL/CJ42GuHC1qZ+3Tmoof9WEGQF9Ae
	 kxG2pFPguBtsA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 03 Dec 2026 17:48:16 +0100
Subject: [PATCH mptcp-next mptcp-net v7 2/6] mptcp: add missing memory
 barriers for rcv_data_fin_seq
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
Message-Id: <20261203-mptcp-fixes-for-siocinq-v7-2-e6d589de9cf8@kernel.org>
References: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
In-Reply-To: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2328; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=bVDMHi3arC69F5fBMAe7YLiRJljF1qfbAVPl438o1Vk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIF50b8DT29O00h2zd/9j+jTe8EJj6ridtb3uUzaf5x4
 02Mfk4KHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABNZnsbwz5DDgmVHe+OPybOq
 1CZU3/07Y1nghBO7V25i36NRwTfboIvhf5DN+aUnRFNLpjm3nZq7S2w52+/rR7cx8TF3OJxa3nn
 9HysA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

mptcp_update_rcv_data_fin() writes rcv_data_fin_seq before setting
rcv_data_fin, but there is no write barrier to ensure the ordering
is visible to concurrent readers.

mptcp_pending_data_fin() checks rcv_data_fin and then reads
rcv_data_fin_seq, but has no read barrier. On weakly-ordered
architectures, the reader could observe rcv_data_fin == 1 with a
stale rcv_data_fin_seq. Since the workqueue guarantees ordering
between mptcp_update_rcv_data_fin() and the worker that calls
mptcp_check_data_fin(), the worst case for opportunistic readers
is a short delay until the worker runs.

Add smp_wmb() in mptcp_update_rcv_data_fin() between the two writes
and a matching smp_rmb() in mptcp_pending_data_fin() between the
two reads.

Fixes: 3721b9b64676 ("mptcp: Track received DATA_FIN sequence number and add related helpers")
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v7: for mptcp-next: not urgent
---
 net/mptcp/options.c  | 1 +
 net/mptcp/protocol.c | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 05b9c66aaed6..7c5e748105ea 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1204,6 +1204,7 @@ bool mptcp_update_rcv_data_fin(struct mptcp_sock *msk, u64 data_fin_seq, bool us
 
 	WRITE_ONCE(msk->rcv_data_fin_seq,
 		   mptcp_expand_seq(READ_ONCE(msk->ack_seq), data_fin_seq, use_64bit));
+	smp_wmb(); /* ensure rcv_data_fin_seq is visible before rcv_data_fin */
 	WRITE_ONCE(msk->rcv_data_fin, 1);
 
 	return true;
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 72be0a8f9d87..45d0276a242f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -573,8 +573,10 @@ static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
 	if (READ_ONCE(msk->rcv_data_fin) &&
 	    ((1 << inet_sk_state_load(sk)) &
 	     (TCPF_ESTABLISHED | TCPF_FIN_WAIT1 | TCPF_FIN_WAIT2))) {
-		u64 rcv_data_fin_seq = READ_ONCE(msk->rcv_data_fin_seq);
+		u64 rcv_data_fin_seq;
 
+		smp_rmb(); /* pair with smp_wmb in mptcp_update_rcv_data_fin */
+		rcv_data_fin_seq = READ_ONCE(msk->rcv_data_fin_seq);
 		if (READ_ONCE(msk->ack_seq) == rcv_data_fin_seq) {
 			if (seq)
 				*seq = rcv_data_fin_seq;

-- 
2.55.0

