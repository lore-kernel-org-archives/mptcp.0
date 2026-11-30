Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008976;
	b=Cp/6VDyD/ut3YYZgfPCAUNckQLotss6bBAr/QmyUFBe1GVy+gZg8Oa9YiBRoyisfgHE/
	 SIGU3H0pAFOJzFHjdAy0OCx2Q7fysEbfLag7tYxIsIAHY4n/OM2kJgppWb2tZIBTn0LpJ
	 dfmLJRdyDgRPsTcwiijrBLfPI8W7sxzRXfjFyb1KlgWcOasfLqN4EBdB7ipFzMrDMqmyv
	 q8wTH6OmK7iahMqQpcLnuWRJ7D4G03ud1RNhZGC5mSIiZOoJkKbSZfx28Owvjs5P7YUFU
	 nWBcZ7O8G7gjVBeOx4E/VsuF4m4HIEg5atcKFdaJ/TCI61HrOSr3uzqgXTdPDPd1VUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008976;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DPyL+X5NmKnlh6FCOJ4NwmKu5MzKHz8r61BUbfOvf7g=;
	b=s/B2p/a4V78VHiMYFZMZf1DfjP5ekKm4Z0fh04+Bc2F/1fJycTchtJHarPcAf2S8udpF
	 mpct+gqGPcp+sf6LM3GMQ+gmtXaIywraM4SzhcQEfA0WTkCOyY+VYJy2lcs/2sMbhUQS4
	 48pCDXihbWw3ObqF0YvlmYj09GATJxtlyOEvo7Z/ovy8y6oCNkGl+5nwMGp+pXbwBBYzd
	 V56LrAnRPs+0jW5RO+MClXq/JKx1Rj+a9NtFMyCh+08edhTN+PFbaTX9qgLobHw7a3adL
	 9ax0i212iR/VaTVXqno0Y408MvrpH/otVYAZ3g0G8MVbpB81izTOaY9EKpsZxCGeg2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+yeZOUX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42061606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 03:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+yeZOUX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 985C71F0089B
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 03:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796008975;
	bh=DPyL+X5NmKnlh6FCOJ4NwmKu5MzKHz8r61BUbfOvf7g=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=l+yeZOUXq8IpdXS7P5WueR6P8gL3vDZGxEMpkl6efS4s1E7t/DM7e+aRFZSxTDHpF
	 nK3McUgNE32xh5gW7DJgpGCUZ1ECYx8lSBY7n8kEGZeaffAWPs7ctmX2peDPUxF0vx
	 vHoubE3Xy6Fu5U9u3RfhnZDf9CorJbtq/tfgGjy5hfiAJ5nIWPqGCABcU4gpEVCCkB
	 O/RNF3p2yfV/6vgBEoNjekaM3B5F312hBN3m+9CRkE9j+gq9ZCklSIoC48LvSrZ5vz
	 M4Gujhao3gXQpqLVKKMwVqmdlcbt5oP5/UiiFKLvUHFag12zI8wHVtnTQScPxQt2nj
	 8iy5IgWxufFXQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-net v5 1/4] mptcp: add missing memory barriers for rcv_data_fin_seq
Date: Mon, 30 Nov 2026 11:22:46 +0800
Message-ID: <bcc3e94fc00f54f7a5ac9fc1a2688c726db0f551.1796008859.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796008859.git.tanggeliang@kylinos.cn>
References: <cover.1796008859.git.tanggeliang@kylinos.cn>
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
index 4ce6a2106228..c97ec5a4664b 100644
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

