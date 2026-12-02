Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203560;
	b=LURgdrnBJJN3cR8s/0qV5UoUE3IaObMdHG/38my2yQMmgTEOfrR4a7yFQJvhtisFsczw
	 cA4bGYUITCdWs0+NlV4danFcUijyFqLZ0fnYmlHTSaeZTkaZbPOtl9LqnU9qel1xCmv+R
	 Xpv2lOf5e66EjeqKPMjoMt+JASWtTRKGoJZbgSiQqV7IGnuwdJQIa34kVdQTs3rNJMIzr
	 RGZcFEUJ2MH1t+aospwFMCdWVOaOdFOnBsALz1tNgIgNejGh8oXvP/EtQeb/yoQf/+rei
	 8Fp1nTBDobjAUBNuNbZkI1AqnWQxxS6tYVQrsSvZ9+cXcQeqGRwQhfFs/uu+CQi6ZEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203560;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NFNzh91tbQdiyxi7IP6yiJT+7oj/8RUWKocD/Crocso=;
	b=m2jsKjGp+ZXBRZpsPvi+rm39lZwXDKWxnqIEj/jOf4uWubVX8eYnOlyaL6IUIisN/f5F
	 yJ0V+RtKGX2Pjnk/VG+nb06UlNeDgEdjy9jzSQGaiBSLg466aIblMTkPxUbvelQkJdQRL
	 LN8iuXfb5kwpz72lN4i/ByBXmC96Z7LsItQFvWgo+7Vvj7EofMsU7igfN/vnCFfq6dQcV
	 CDVPzm3LHk4r/mEZ/V7Lz4LpK8UiV5/4ybE1feHe5g52e5KiNb1c79U32dOs7c/F6xCQf
	 CUvPTkNd6sROw60KaOkkvzqyb4+r6SlCFa4rDZtvOgOg1Yvb88Nqro5fVVXOMyj/tgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae+YaBbg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB648606A31A
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 09:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae+YaBbg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD361F00897
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 09:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203560;
	bh=NFNzh91tbQdiyxi7IP6yiJT+7oj/8RUWKocD/Crocso=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Ae+YaBbgxYQn0K0v/KORYxnxDrHE+eQoooz185U7CjlTJNkc4uKEi0eMpVquJ1yXW
	 9P67RbQQFegy4NuIcScEi/tyNkchBP4CKVZTd94FW5csJYwGZYLYJs31IIa2bNzqAG
	 yP54x/3+PJYMzOP62y3i6lyaN+0Nlshegs2Pr9HxTZrS1IuilOGF/LCdrT+mV8iQEY
	 p0qlrQbhp4QI8oXuyWmlo98lsSdaHLF0vdM/zTo/F8I1LAz1M8Q9FhiFN2C48VjIuX
	 HO7kCkxb76TsXVsYhN0DhwPBPxSj5GZNn7XsZpw2jwBeq3DXqqoG6k7LaiSrad/Snh
	 H8yTvMh20kx9g==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v30 1/9] mptcp: add missing memory barriers for rcv_data_fin_seq
Date: Wed,  2 Dec 2026 17:25:37 +0800
Message-ID: <1be645918ea7f747f40dbbdf471c95c959d04b6b.1796202728.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796202728.git.tanggeliang@kylinos.cn>
References: <cover.1796202728.git.tanggeliang@kylinos.cn>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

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
index b9c6e5a615c8..abc56a1bd07a 100644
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

