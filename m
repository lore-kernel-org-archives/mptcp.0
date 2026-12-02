Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247116;
	b=tCMBgVmVo4X44vRUXUe530kMO6OqC+j7ZeQigMcIKkjd/VCFnC3b9CeaXzHDRGQPqFFR
	 oTV4UyO3cSUvn+8w+8J/BxeIfLbLFZayDjbrd2Efg/2VcQA53eOKLuVsNprahfExWhaI+
	 C1HjaMApQcE3LwMbIG+yDNAMroakVskANXZG7XGZoXYTxTF14PLyWDLHaeLTeARNp7BU4
	 Alsg50I6qdX7MzmlhEbWu9gUjiKe0f27aUjqN2W0AqM2mYF9Jp3FZOGddjQ6cWazKVDwA
	 u++K9oQzMdA00GGedH63AQBMkPt/yXrrXFw086OAfOxeTsiKpO8do6vm6/USynED1Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247116;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BV4wMUPNbXCAPYABgwHQWVYTNE3NHB0TNbtw4oLBRpU=;
	b=lB/jEqH3dS52/IjSL1mA87ng80Uskszz4FlagC1bhSw+/EKRjD6dB3DE+Wn4iEuKS/7z
	 53Vo4/PrvxhOzmkAnj2mJlrWrFVqdU4pOZKGocK4u2mm0QBkYpKaeFrqWBTYqymYSuuoJ
	 1K+LCgwTOHFdVYp/VSjrx0EQdCN0p/5EZ34ZKnZmNCCRe9/NV7zBdh4+gY+zoxcG3mEz0
	 L7T32erQICRkbcGDoSW7tv1H1vBRz4PqKeZsTGFw97HGyNmcdP8wjOwMk921gZ2yNRqSd
	 Ojt6NTEz3mMyV23/bykITi2yusw/VAc5ZTrG/QSrBLTq6vdpueWqUhVWR4F5ZFjCOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfK4V+yb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A1D606A322;
	Wed,  2 Dec 2026 21:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfK4V+yb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2897F1F00896;
	Wed,  2 Dec 2026 21:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247116;
	bh=BV4wMUPNbXCAPYABgwHQWVYTNE3NHB0TNbtw4oLBRpU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CfK4V+yb4RRr2uPaZMoEr+zVmZl9AIAk0QfR6yfV3oZlCQwV1FtlqA+WwTOkhjK58
	 WnttNnN1hcEyfwVq3bihmiv3VXtLVuLaNqQzluWNVl204I2Ij7KEWYh9RHNhnfRVsj
	 CM0BcDsMQcqq/x4QzMisid6i+w0MG5OMh5VOyPL33yKLLmRiTiWWp0hFzLQ90FFA5n
	 Me4yI7MvbWriGiF/uMSfg0gGOIcGOXTW/ue8UM1avP1Zn9SZmHIsn+KATY1eTqpn8j
	 lcTqbuLhc5uCEW0AaLcALi/USSYuoRTGopy6zNKRIIjQPQrslYgEBt7v0eCl4y55/u
	 UVReNf/Az56+g==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 02 Dec 2026 22:29:32 +0100
Subject: [PATCH net 2/9] mptcp: keep an orphan while it can send its data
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
Message-Id: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-2-9f03efcb1a17@kernel.org>
References: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org>
In-Reply-To: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Davide Caratti <dcaratti@redhat.com>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3583; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=AyhMNA66WRkOaygGQsogwq36/Mh+2ly45BoU9gQdeIQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIF+mzPP/jqX+dhWOTW887f80mR7yWeElMJ1d+tZ0pYy
 l0ehxh1lLIwiHExyIopski3RebPfF7FW+LlZwEzh5UJZAgDF6cATMRNj5Fh04zUTc9DIs50X9x5
 /JaI0dFCxm3s4ZVS58y5Q79Kc/svZmT4E9fWGm1Sukfl0bJgZ9FDV34FNfA0fV7zVMpW8lrs7oX
 sAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The close timeout of an orphaned MPTCP socket started at close(), and
its expiry reset the connection, while some data could still be waiting
for the peer to open its window: a peer reading slowly or pausing got a
reset 60 seconds after close(), and lost the end of the data, while TCP
delivers it.

This timeout is there for the DATA_FIN exchange, see commit d866ae9aaa43
("mptcp: add a new sysctl for make after break timeout"), and for an
orphan that can no longer send anything. So restart it when the DATA_FIN
is sent, and when it expires before, as long as a subflow can still send
the data, which is then pushed again: an established subflow, on which
the peer acked something recently, at least the window probes. Until
then, as for a TCP socket that is not orphaned, nothing limits how long
the peer can keep its window closed, while it acks the window probes.
The timeout still starts at close(): the subflows are not TCP orphans,
so its expiry is the only check that the orphan can still send.

This was reported on GitHub, with a reproducer: a server writes 2 MB,
then calls close(), while the client pauses before reading the rest.
After a pause of 90 seconds, the client got ECONNRESET, while TCP
delivered everything, as MPTCP now does. If the client vanishes instead,
the orphan is now reset as TCP does.

Fixes: e16163b6e2b7 ("mptcp: refactor shutdown and close")
Cc: stable@vger.kernel.org
Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/647
Reviewed-by: Mat Martineau <martineau@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index d6a07fa4b4e4..82a0cbe38192 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2814,6 +2814,28 @@ static bool mptcp_close_tout_expired(const struct sock *sk)
 		  inet_csk(sk)->icsk_mtup.probe_timestamp + mptcp_close_timeout(sk));
 }
 
+/* Before its DATA_FIN, keep an orphan while a subflow can send its data */
+static bool mptcp_orphan_keep(struct sock *sk)
+{
+	struct mptcp_sock *msk = mptcp_sk(sk);
+	struct mptcp_subflow_context *subflow;
+
+	if (!sock_flag(sk, SOCK_DEAD) || msk->snd_nxt == msk->write_seq)
+		return false;
+
+	mptcp_for_each_subflow(msk, subflow) {
+		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
+
+		/* a live peer acks at least the probes, every TCP_RTO_MAX */
+		if (__mptcp_subflow_active(subflow) &&
+		    tcp_jiffies32 - READ_ONCE(tcp_sk(ssk)->rcv_tstamp) <
+		    2 * TCP_RTO_MAX)
+			return true;
+	}
+
+	return false;
+}
+
 static void mptcp_check_fastclose(struct mptcp_sock *msk)
 {
 	struct mptcp_subflow_context *subflow, *tmp;
@@ -3151,6 +3173,11 @@ static void mptcp_worker(struct work_struct *work)
 	if (test_and_clear_bit(MPTCP_WORK_CLOSE_SUBFLOW, &msk->flags))
 		__mptcp_close_subflow(sk);
 
+	if (mptcp_close_tout_expired(sk) && mptcp_orphan_keep(sk)) {
+		mptcp_start_tout_timer(sk);
+		__mptcp_push_pending(sk, 0);
+	}
+
 	if (mptcp_close_tout_expired(sk)) {
 		struct mptcp_subflow_context *subflow, *tmp;
 
@@ -3392,6 +3419,10 @@ static void mptcp_check_send_data_fin(struct sock *sk)
 
 	WRITE_ONCE(msk->snd_nxt, msk->write_seq);
 
+	/* an orphan's close timeout is for the DATA_FIN exchange */
+	if (sock_flag(sk, SOCK_DEAD))
+		mptcp_start_tout_timer(sk);
+
 	mptcp_for_each_subflow(msk, subflow) {
 		struct sock *tcp_sk = mptcp_subflow_tcp_sock(subflow);
 

-- 
2.55.0

