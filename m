Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316512;
	b=5P4dnC2gKIVX66jaRwSlimC+1g0rhCIwkSeICefxsFPXu1huLHa1S7Nz+kuAiwax+wjX
	 sm2vaC6p7BOzDPObOh+0OU6avwxCp8kCdFTMao2Re4oHHflfJ5RLRhyJyrd+rbHrAdZXm
	 6S8zsMDDQg6nuiKQXgx7hgPl2t58FbsmSRKEh0Y4xTDfK64+vWswQ/fdWWnvMM+lGrffZ
	 2+ZTWYFNFsJSsCyPB3WxJeNyTBGWLoqjad/wN7s6UVO7OSrIFq8M5SJKVmIgP/ACRX0u+
	 pEOZDE/qU0v8zwpb5QuyjlYgEYpwDEKtTF/fgkb7jcAybUuKWkhfBRd0JqBNnL+LbYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316512;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WFWIpRQ4dgjzR8LzFk3DfLt7fcf204ftlgIQg9PHJ2Y=;
	b=TfVdjgbadbXUQsUb99dKNwGvZzhVtLDuTGzppt+YOiMZB75SWiSc2MPVzJEk8cfkUx3N
	 2UkoE1K34kzSyANiW4QGOOZXq62gSBbS1hwclEID7UtuzIM1UHJR1wljqikyd1IvYH7/C
	 d1jHQ4ojYK84WqU5v624kgpZZExpro4y98kU4STOEnojscZ5uRjMmHNoBwPk3OFwCi6EQ
	 O6GbInGWyFRLzujP+lvJLdckjKw4hlZytAU13gMMFHJ8O6UfNwvSoQL4G3fZ5QrNn6nCM
	 Z8NVDW5ZhqqwFPpZ0AQB8n/8znHwPN8m85FJC77f2qMBI9jvIdJLWCYzhCpcotjMLMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c7Q/mghM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BC1606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 16:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7Q/mghM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828CA1F0089A;
	Thu,  3 Dec 2026 16:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316512;
	bh=WFWIpRQ4dgjzR8LzFk3DfLt7fcf204ftlgIQg9PHJ2Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=c7Q/mghM0GrmWP9SJLYJZEBbIZWi8Jv6FPoepyre5uHkY7BHUFf0MF3WRAfBq7B+m
	 +yA200QlZoLpJRhl+s8ryodMPohwVG6SU/f5NCto3WJYgWPJslcMayr0+1P6Ayo5yu
	 d4r0YAHDNYXId4P70xEFQoJkbYvmqne5KrlxWeajqc7Va63u3RymYpxMweghoBst3M
	 zT9s3Qlc1K7SBUibKlswOBY35bhoCoq8DKY9i/DlseeQ5XyvaKQML2HYXA3t1YoLfT
	 s5HC2DQtx2a+UZB/UgE2NvyCC+7f7/aKa0TUwGocoaOJQDtbXJaTX7TptrHOJKKEnM
	 BFAmhUtUi6Y7Q==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 03 Dec 2026 17:48:18 +0100
Subject: [PATCH mptcp-next mptcp-net v7 4/6] mptcp: add mptcp_inq() for
 SIOCINQ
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
Message-Id: <20261203-mptcp-fixes-for-siocinq-v7-4-e6d589de9cf8@kernel.org>
References: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
In-Reply-To: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Zqiang <qiang.zhang@linux.dev>, Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2241; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Jv+HEPIP6c9rcoNDNxRE3nJrN9erY+kRwTWsX5M9Y5g=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIF50Y63PpjxDn3wJ+Xbaslfse/rXj81nfZtaM3+h9yC
 PwwnxbU0FHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCR2fYM/zNWJL94sotJScTi
 YuC1m8fZZEvTv956ad5w1ceNc9fdN2cYGbr3Zk1Nfpe2XO7escLj77WPvjLQMiw5HPjk6YQFgf8
 idBgB
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

Add mptcp_inq() to compute readable bytes at the MPTCP level using
mptcp_data_avail() (bytes_received - bytes_consumed). It returns 0 during
handshake (TCPF_SYN_SENT/TCPF_SYN_RECV), INT_MAX when avail >= INT_MAX,
otherwise the actual byte count.

Unlike mptcp_inq_hint(), mptcp_inq() does not include the FIN byte.
Switch SIOCINQ from mptcp_inq_hint() to mptcp_inq() so that FIONREAD
reports 0 (not 1) when there is nothing left to read, e.g. after a
DATA_FIN, matching TCP's tcp_ioctl() which subtracts the FIN byte.

This has been reproduced with a new Packetdrill test, checking SIOCINQ
once all the data has been read, after the reception of a DATA_FIN:

  mptcp_inq.pkt:29: runtime error in ioctl call: Bad ioctl optval: expected: 0 actual: 1

Fixes: 644807e3e462 ("mptcp: add SIOCINQ, OUTQ and OUTQNSD ioctls")
Co-developed-by: Zqiang <qiang.zhang@linux.dev>
Signed-off-by: Zqiang <qiang.zhang@linux.dev>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v7: moved before the inq_hint changes, for mptcp-next: not urgent, and
    commit msg: Packetdrill reproducer
---
 net/mptcp/protocol.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 56f06b2fb452..c706468d4709 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4425,6 +4425,21 @@ static int mptcp_ioctl_outq(const struct mptcp_sock *msk, u64 v)
 	return (int)delta;
 }
 
+static int mptcp_inq(struct sock *sk)
+{
+	const struct mptcp_sock *msk = mptcp_sk(sk);
+	u64 avail;
+
+	if ((1 << sk->sk_state) & (TCPF_SYN_SENT | TCPF_SYN_RECV))
+		return 0;
+
+	avail = mptcp_data_avail(msk);
+	if (avail >= INT_MAX)
+		return INT_MAX;
+
+	return (unsigned int)avail;
+}
+
 static int mptcp_ioctl(struct sock *sk, int cmd, int *karg)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
@@ -4438,7 +4453,7 @@ static int mptcp_ioctl(struct sock *sk, int cmd, int *karg)
 		lock_sock(sk);
 		if (mptcp_move_skbs(sk))
 			mptcp_cleanup_rbuf(msk, 0);
-		*karg = mptcp_inq_hint(sk);
+		*karg = mptcp_inq(sk);
 		release_sock(sk);
 		break;
 	case SIOCOUTQ:

-- 
2.55.0

