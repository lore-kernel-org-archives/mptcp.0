Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274105;
	b=WeUP4jcH2ok+g6xsByH0NS7+ia6pxg/PPgFscj0UVWMYzPtwcENiMxrlTZtM03nolclX
	 +VlM6gr9MMs6+iFF0/Lz+4UQ4vNk+2pB3mXZMmgDnintb9sTKDMYbzzbjwh+7yGbAQZ/U
	 n3vMFuTvuhGd8RWLNzYkSpWcN4PjDctXW6MzJurJH2HInEXOSPF5J4Ymr7a3rja45ZBpm
	 +WtR/6tUS+Ey8kUVAPq4d/YnydGEBXBOgNxtVyjvi+reRS3ht0GLWn8amzLwksGws2Mvj
	 UwSMjnnoOx+PSXb393BOH/MKsmtYO/L4ivVW+XyvyQoh9ErAOW41TwkzcBRMJ+Umsxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274105;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oXIR6hY3JchfTS8DgNmnLhEB7m3/9mPFBkocoszIrn0=;
	b=KxLD17B6/nqZyJTR7ZNDa27yBqrPhB+whFScpxrwCFSZ0E02Ve49vdwpJ78bbsGJPBMh
	 UhJrqO7VvKUuuArCqB1lZrOYRw+TkJWI614qzflmjOsneHgJBiTm86+TdOFY6jLj0uR+m
	 wchZyouhddvmMI+KMWlnuHmrwSZ2rYPnheAZul7+LiwW4yUhmtPjl2B+h4EXwVySCfVC+
	 ggap99YdjSDJ1uezepV7DrjUzMrvm5/v3hklJ/nbHO/jXC/tRdBOu7/EXBGO509e725n9
	 lDPTWLrpD10dd37lK2cpqGu+rhJsP13CylFU/w3YUGOAoDf82TOkIQJg/1XbSs/ygCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CervefJl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3D2606A32E;
	Mon, 14 Dec 2026 18:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CervefJl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BC7C1F0156B;
	Mon, 14 Dec 2026 18:48:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274105;
	bh=oXIR6hY3JchfTS8DgNmnLhEB7m3/9mPFBkocoszIrn0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CervefJlQk+iHlFiKNKe6mRdAUzFloTsb7CmYIScYlsCz6eqHSUz8/yPh2FQ0JzAW
	 dvbdMvCiklwo7uaH6PQHIS3itYybivNVqPMJfnne1KLFFDILLvy0v/TE+4V4XAkmyh
	 cM/OZLWpWenpDeOSSiPxACMH6633Z00GBsfZvuO0CX5QisqKgiDkkieJpT7GsE9ych
	 iVEEvPob2gDMoTiVqR4n7SzsrOCsNdgpKAwvDX4MDGjNbb3p7aS/tSn0bwrogE3asV
	 8DL8gTjeyzwUC0+d3jjC+Nmb4zpNBdxTCM5LIg2IbZWh+mnfTDqw02ccqMKPLnnoGK
	 58T2F2dYSMgBw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:20 +0100
Subject: [PATCH net-next 10/13] mptcp: add missing memory barriers for
 rcv_data_fin_seq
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
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-10-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2291; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=kM4D8QtrxykVtQCWb5uAdPK8Jh3VyhCnc5PynunQ3Dw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLG+WzZ+kfPS3eB7D33VfHx03Dzstwfbu+C8z07yJb
 dzdZ0O9O0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACbC5czIcDqs85L7jWdi3v7Z
 h1+kptfwNG3kXbRgy+x7c+UUlzxV4GD4X1acOX/7bWmN6rt9Xyr9NOeHr99QkfMnoLBWlVVo34M
 UFgA=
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
 net/mptcp/options.c  | 1 +
 net/mptcp/protocol.c | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 3b10884526b0..9d06cc8a37a7 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1197,6 +1197,7 @@ bool mptcp_update_rcv_data_fin(struct mptcp_sock *msk, u64 data_fin_seq, bool us
 
 	WRITE_ONCE(msk->rcv_data_fin_seq,
 		   mptcp_expand_seq(READ_ONCE(msk->ack_seq), data_fin_seq, use_64bit));
+	smp_wmb(); /* ensure rcv_data_fin_seq is visible before rcv_data_fin */
 	WRITE_ONCE(msk->rcv_data_fin, 1);
 
 	return true;
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 394acacf2dec..d6a094259e6e 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -572,8 +572,10 @@ static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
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

