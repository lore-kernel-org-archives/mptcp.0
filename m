Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044078;
	b=uxbQp3lmAOnDlM9COp92T0CjvCKHKTIDQNCBATeBBc4/n6/119DcWkDg0JCnwGBoWJd7
	 5vimOmdEQ8HXwPWjLMnFRAGT07g3cebLfrCi4kOQpW3r8+3XJNzxbkAsWvqrYuy5NSfyk
	 awJK9eocgic2UXKMIIJUreoGNnYl+4RJdwHLpcOJMS17I8dZPCr4zy/eAlCsaM39T9R0b
	 l3Twi+ceRDo7ddAqjpxahuDXReRVnCVR5t29E0kkyNHBUZD0Bcf+SrxV1BFOLdK67231T
	 02sTzlMKZvMH4EKwicVPCpVvVV8e3YqoIuwO+ZO1p9hz4Z59JOngS5MQYy/Vswg5jaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044078;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gb38pJri/4UH66XNhNZ8Ou6UY46hbDh0NJ7g7tAWrtA=;
	b=WkSco+XxHYKUpD6jYYNs8K0DQ72o8WF5S7wSX2a2YrdaG+wO/hMsUWtM8pqOqLrz6IC8
	 /+bCf4o8mQ7IUJa+8T5nl87ykiTnhRs+CXqhwp1K4kkwHaakq7Kq0IJuXXgtXv4sbRDHG
	 XbmlcgNbL08510Tm6qmt8e67aTmhZXPRcS16QZ9+r5IxTNKww1xC+b3duUAsCEsnCqBJp
	 9PBsQqF4eQxodyQxQSoCYX8F+VFHuB1wxdbYf/kH/cflNXY0tYCSMnb53ksbGtsJyJCUL
	 4WZ5hFX8DkuzaROdGL5l0xJ4d+eRvRV9EJu/Hhp2krMqTK9kQmXvWhCBwqpJgfn+d9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cawWv0+f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E38606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cawWv0+f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 123511F000D9;
	Wed, 23 Dec 2026 16:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044077;
	bh=gb38pJri/4UH66XNhNZ8Ou6UY46hbDh0NJ7g7tAWrtA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cawWv0+fzP1qU3JHO2TXAjxrQaoTD98+m6IpXZ1A/R4P9lHFGZ3KmNJ00DSrUDuEM
	 b0orySsjqbQfP78nOv4PIaiFcbSGD8L2y2zUeljSjHKBMs2NQJpsQMlFLkTBqmtJWn
	 8SEAN5BYeKN9VfZdx/lfIy9/5RBIZuNyFgu4vvRnuN5VknPMbmpifpCRWfaUzIWXlA
	 UzSohN3KlCASM9Fe/UBKm5Nl1r7KIspcoIAXrGZLp6DKiuO8Yp39tJ0DWU0FZvpJGb
	 LPwrR3AO2LQiz1P1bJ6vjvdfsaOQUhAquC42xZrGHZWvH8DC3Kys/S7oHZVEdHb0Tf
	 xvU8ukHvSHUkw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:35 +0100
Subject: [PATCH mptcp-net v2 12/16] mptcp: pm: bound extra_subflows
 admission on userspace PM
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
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-12-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>, Quanye Yang <quanyeyang@proton.me>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2846; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=GZ6wnfZWqlbSoctA/i+rSGzyRktxgWhvEyN5gguybWg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f85N/2w8XbPKzFpSRDdKWt+u7OikR3cPPa/iWf3W6
 RtrRtWWjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgInIT2b4Z/zpgM6bConLB1Je
 nDm6Yv5tVfbwHUlF95SublB5q9fDv4SR4Xh28sWd+jenJoRaNjr/lrnr5b6tJGLbuYLdDnNELmb
 zMAIA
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
via Netlink are handled in a following commit.

This issue has been reported by Clashiko, while reviewing the patch
adding the guards. It has been reproduced with 256 MP_JOIN subflows:
the counter was then back to 0.

Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows underflow")
Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629
Co-developed-by: Quanye Yang <quanyeyang@proton.me>
Signed-off-by: Quanye Yang <quanyeyang@proton.me>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: lower the limit by one, not to wrap mptcpi_subflows_total
    either, and mention the Netlink path. (Clashiko, Sashiko)
Since v4: new, from https://patch.msgid.link/20260904051150.1196427-2-cui.tao@linux.dev
    commit msg: how the issue has been found and reproduced.

Note (Clashiko, Sashiko): the Fixes tag is the expected one: the counter
could already wrap before, but without any warning.
---
 net/mptcp/pm.c       | 6 ++++--
 net/mptcp/protocol.h | 3 +++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index d23589ba4f94..765a8f579a1f 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -557,9 +557,11 @@ bool mptcp_pm_allow_new_subflow(struct mptcp_sock *msk)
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
index 0c41ebb0e402..dff978f969ee 100644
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

