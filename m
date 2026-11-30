Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019970;
	b=rf8Ga5zFmalAFLTdjvZDJhp9QTLaE6iBTuYp2TJNGSjXNv1pYgCpNZIdGOIBSVJMGgBG
	 OSPTYNTTrq9mEMhMd+9BXuu7Y+ZogeckPtKkK3W7MG4WNz6bFoubz2pbCT4zqxYmw9drS
	 geXMArYeelavSR1mBi2CeqQOlTHEeg7Fz33z9jne/Lusl43ObGNAv/Nms5ZOZYbIZh6Fe
	 lKfUHR4kuxH7rzw3GUbA2oRGwpJ91R/V9xZx2SQHKK0GGuJLGx0r/d5Qn4Db9RstS3FIF
	 5x+Xi1FCvo3UL/GVGBmLa7uuEoVJwxvaWuO/Eqpy/IUWyCKiUSK2946L7kKri4F/fUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qjzVSDkyRctbGysNYaskZkqTQpFyE7jnSVdTF1Y78yY=;
	b=qRXJWyDpnLFo582mmKZ4hZbDP8Dd6lC4vgmDMWhxWDttfjN3RJ6wbWRUpj/6S2/W61It
	 QnWVJ6LsKYmm/b7uzTPFvigJe/JQKPvY+/RBLfhKi1HGder9NC+W9mGQi7YxyWvZAEC0X
	 zvAWSxRp2pw1H+oQoUWJWpibutWRJKKp++CyXQNa2DwD0B+KmKg/uA/hldVeUSY2RHh8x
	 nAOZxdVQ9cfNDOndn8TAslDoD34xw5bhmGyUXD9JXeagTLB521833L80Km7T+2b7EUmbL
	 OX3etEGGfaLGtKzEuqFlLaxq+0CtnUJ9TxbywvvNi3SHb0H80f1e1qolYWb5XudaRLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbQ+6nB8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF428606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 06:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbQ+6nB8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B9821F00924;
	Mon, 30 Nov 2026 06:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019969;
	bh=qjzVSDkyRctbGysNYaskZkqTQpFyE7jnSVdTF1Y78yY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kbQ+6nB80XmUcJn3YVHnFSEcBdgg7wEM27COXFmH8rsi06AsCsYiEHX2vHq20AUJi
	 AffkAF7MvCYcBiIVFekuxPAtHH87MDBa3aEe+JOSsjti40mUTTqG5h9kbu+tgUa/FD
	 G93jedDGxvgGbzi5CBn3kGrblV5FwRWe6Chfju2D/JW48oSjbEGWJx2GgmENL2AkH2
	 WhdbWvqK0qKDXvDdgM51k3cfmytM52gyUIA+R0s0CYkovNoLr2hqaZFt0WGpHglL4e
	 CYPhYQZk0nUeWV5PiTReIHIc+ATKqTLb8xp7JOeFP+61V6C3/IfP1n+Bar0LU7HTk/
	 OcNNKuWpHfC7A==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Cc: Geliang Tang <tanggeliang@kylinos.cn>
Subject: [PATCH mptcp-next v12 4/7] mptcp: handle SO_ZEROCOPY in setsockopt
Date: Mon, 30 Nov 2026 14:25:51 +0800
Message-ID: <04d1dc614279f7a7003ad5470b43bffb52ec1902.1796019473.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796019473.git.tanggeliang@kylinos.cn>
References: <cover.1796019473.git.tanggeliang@kylinos.cn>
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

SO_ZEROCOPY is currently rejected by MPTCP setsockopt with -EOPNOTSUPP,
even though the matching MSG_ZEROCOPY path in mptcp_sendmsg() is wired up.
As a result MSG_ZEROCOPY silently falls back to a copy on MPTCP sockets
because the opt-in flag is never set.

Expose SO_ZEROCOPY through the SOL_SOCKET setsockopt dispatcher. The new
mptcp_setsockopt_sol_socket_zerocopy() helper validates that val is 0 or 1
(matching standard TCP sk_setsockopt), flips SOCK_ZEROCOPY on the msk, and
propagates it to all subflows. sync_socket_options() also synchronizes the
flag to keep subflows consistent.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/sockopt.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index 922f6ae5c80c..3391f7a9d983 100644
--- a/net/mptcp/sockopt.c
+++ b/net/mptcp/sockopt.c
@@ -184,6 +184,31 @@ static int mptcp_setsockopt_sol_socket_tstamp(struct mptcp_sock *msk, int optnam
 	return 0;
 }
 
+static int mptcp_setsockopt_sol_socket_zerocopy(struct mptcp_sock *msk, int val)
+{
+	struct mptcp_subflow_context *subflow;
+	struct sock *sk = (struct sock *)msk;
+
+	if (val != 0 && val != 1)
+		return -EINVAL;
+
+	lock_sock(sk);
+	sock_valbool_flag(sk, SOCK_ZEROCOPY, val);
+	sockopt_seq_inc(msk);
+
+	mptcp_for_each_subflow(msk, subflow) {
+		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
+		bool slow = lock_sock_fast(ssk);
+
+		sock_valbool_flag(ssk, SOCK_ZEROCOPY, val);
+		subflow->setsockopt_seq = msk->setsockopt_seq;
+		unlock_sock_fast(ssk, slow);
+	}
+
+	release_sock(sk);
+	return 0;
+}
+
 static int mptcp_setsockopt_sol_socket_int(struct mptcp_sock *msk, int optname,
 					   sockptr_t optval,
 					   unsigned int optlen)
@@ -212,6 +237,8 @@ static int mptcp_setsockopt_sol_socket_int(struct mptcp_sock *msk, int optname,
 	case SO_TIMESTAMPNS_OLD:
 	case SO_TIMESTAMPNS_NEW:
 		return mptcp_setsockopt_sol_socket_tstamp(msk, optname, val);
+	case SO_ZEROCOPY:
+		return mptcp_setsockopt_sol_socket_zerocopy(msk, val);
 	}
 
 	return -ENOPROTOOPT;
@@ -351,6 +378,7 @@ static int mptcp_setsockopt_sol_socket(struct mptcp_sock *msk, int optname,
 	case SO_TIMESTAMP_NEW:
 	case SO_TIMESTAMPNS_OLD:
 	case SO_TIMESTAMPNS_NEW:
+	case SO_ZEROCOPY:
 		return mptcp_setsockopt_sol_socket_int(msk, optname, optval,
 						       optlen);
 	case SO_TIMESTAMPING_OLD:
@@ -396,7 +424,6 @@ static int mptcp_setsockopt_sol_socket(struct mptcp_sock *msk, int optname,
 	 * SO_CNX_ADVICE is currently unsupported, could possibly be relevant,
 	 * but likely needs careful design
 	 *
-	 * SO_ZEROCOPY is currently unsupported, TODO in sndmsg
 	 * SO_TXTIME is currently unsupported
 	 */
 
@@ -1682,6 +1709,7 @@ static void sync_socket_options(struct mptcp_sock *msk, struct sock *ssk)
 	}
 
 	sock_valbool_flag(ssk, SOCK_DBG, sock_flag(sk, SOCK_DBG));
+	sock_valbool_flag(ssk, SOCK_ZEROCOPY, sock_flag(sk, SOCK_ZEROCOPY));
 
 	if (inet_csk(sk)->icsk_ca_ops != inet_csk(ssk)->icsk_ca_ops)
 		tcp_set_congestion_control(ssk, msk->ca_name, false, true);
-- 
2.55.0

