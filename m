Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586940;
	b=1TZvA0W/jHyaq2AQPXk1fj6doj+ne4spE+POmhgH63OZ5TlQvJUVMXK6KHNvPv6xCZRX
	 3OjsSIXHjx1slexS7PaJd/kDbY5YiNX6GT1s2k/jro8JSr/bNdBcuSIv00ZlDRlltwM0+
	 KpoyKRL8UkbX6YZqu4l8YMpFHkXvxbVbsTqI6Nq3tyEMRX5b6OLL+HwU95eeW6g/TZiTr
	 fPChj7FeDCCdLggQkKMIgZXa0/MvhWrc1bx79s/6wgOhyrThy6n/U20Aj6AxpCR3Mi0q3
	 4nUuUR052xh9Utz3JFT3JEd9z2yL1ZwzHEnE/Eyiz9lvdRc32XB1mriO4nLB+JDkVXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586940;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=j/W3pL/fkCEHMpdqAPaCz3MsbRmD6maliMYGRlMayTA=;
	b=RJwt3TUEGL0ljp/Nd4DVo8CGT0QL+YRN4xWcwmSwJChc3z3Jw3mu2OrX5RnHb0VHmrhK
	 dB8OX4C+WEH36p0izK7PL4Ps2n1wZQOxYJjSE5F41Fnb1nVPN3uEqJB9chyBJavptMPe7
	 oSF+++4Ndl3KF0V25qJytylrBs2pNI2k1TtPpyDteUOZbyOeYe2Q2xceQ4cwDbwmJX8/j
	 MR5YLuE0nXOqHY33D4tgYDNgaLB1W+PkX/i9iiRuhyrT4WAsGDceT0n6NOc72lv9ZhwyN
	 e1rp/d9atupBjkCxrXS8sn66qs2auOMglwm9K7grhWYdKuycTv6XY4GRyzcOFZe2kCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHqek6o1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D097606A684;
	Tue, 29 Dec 2026 23:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHqek6o1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6B2E1F000D9;
	Tue, 29 Dec 2026 23:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586940;
	bh=j/W3pL/fkCEHMpdqAPaCz3MsbRmD6maliMYGRlMayTA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JHqek6o1asEbMOUnfZldAcfLg3Zg/MGSGh3SuzgnGLGT/JlW4RbzFQC3OBuGR691c
	 MT9cwYzHScuSTd1gwNVRR1m0/ZoJ2V3AylgpdVB4CbEQK/urIyC2Y6zqXXb3gH5Fm7
	 ls/5Te3yiAfkHQl9kV30G5q2gycpJLvpxcjay+3s0pD1MPNnIL5uQyj9v1qGLopgCd
	 LMliLn72yM4o/qKR79+EVZCZalAfKB15CXMjDxRYmq0u8bmqpwiAbxMgOYbfM1CYEb
	 5CHntoHlvwF62i2WW7L1aR+9+bGDaxbBnAzztfdxKTkId2nuu8jxAZBqr+EU7qctkJ
	 FzXECE+1lgwXg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 00:28:18 +0100
Subject: [PATCH net 10/11] mptcp: pm: bound extra_subflows admission on
 userspace PM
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
Message-Id: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-10-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>, Tao Cui <cuitao@kylinos.cn>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org, 
 Quanye Yang <quanyeyang@proton.me>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2975; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=/EP+qGekQKK0mMVzn7ZLYJKI+R1hdSfsV0DDq8+SKoI=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNnKR5GnK+XbJWTOHZ0VGu9v9QgtXujg1lL3erCux9a
 7lC5tPnjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIkIbWD4H5Yj6/Fvw2GhOcv2
 ZDBnZ14NL0kPvaZjcPv5ookvji41+Mrw36mOyfxX+P3MlzNfXJhrbykcfz56Cav/QcuGHX/rnUQ
 XcwMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Tao Cui <cuitao@kylinos.cn>

mptcp_pm_allow_new_subflow() increments the u8 extra_subflows counter
for every accepted MP_JOIN on sockets using the userspace PM, without
any limit. A peer establishing more than 255 live subflows wraps the
counter back to 0, which then makes the underflow guards warn on the
next subflow close, and corrupts mptcpi_subflows_total reported to
userspace.

Refuse new MP_JOINs once the counter has reached U8_MAX - 1, so that it
cannot wrap here anymore. The same goes for mptcpi_subflows_total: also
a u8, but it counts the initial subflow as well. The subflows created
via Netlink will be handled separately.

This issue has been reported by Clashiko, while reviewing the patch
adding the guards. It has been reproduced with 256 MP_JOIN subflows:
the counter was then back to 0.

Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows underflow")
Cc: stable@vger.kernel.org
Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629
Co-developed-by: Quanye Yang <quanyeyang@proton.me>
Signed-off-by: Quanye Yang <quanyeyang@proton.me>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: the Fixes tag is the expected one: the counter could already wrap
before, but without any warning.

Note: mptcp_can_accept_new_subflow() doesn't check this limit: with SYN
cookies, the extra MP_JOINs are only refused when receiving the third
ACK, with the same reset. This is harmless.

Note: "mptcp: pm: userspace: cap extra_subflows on Netlink subflow
creation" is going to be sent to -net later: the subflows created via
Netlink can still wrap the counter. This is not new, and CAP_NET_ADMIN
is required.
---
 net/mptcp/pm.c       | 6 ++++--
 net/mptcp/protocol.h | 3 +++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 1d114e3b3284..691c9e490a33 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -563,9 +563,11 @@ bool mptcp_pm_allow_new_subflow(struct mptcp_sock *msk)
 	if (mptcp_pm_is_userspace(msk)) {
 		if (mptcp_userspace_pm_active(msk)) {
 			spin_lock_bh(&pm->lock);
-			pm->extra_subflows++;
+			ret = pm->extra_subflows < MPTCP_PM_MAX_EXTRA_SUBFLOWS;
+			if (ret)
+				pm->extra_subflows++;
 			spin_unlock_bh(&pm->lock);
-			return true;
+			return ret;
 		}
 		return false;
 	}
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 724dd670bbeb..d2af8dd0b723 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -233,6 +233,9 @@ enum mptcp_addr_signal_status {
 /* max value of mptcp_addr_info.id */
 #define MPTCP_PM_MAX_ADDR_ID		U8_MAX
 
+/* mptcpi_subflows_total, also a u8, counts the initial subflow as well */
+#define MPTCP_PM_MAX_EXTRA_SUBFLOWS	(U8_MAX - 1)
+
 struct mptcp_pm_data {
 	struct mptcp_addr_info local;
 	struct mptcp_addr_info remote;

-- 
2.55.0

