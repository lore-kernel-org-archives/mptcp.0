Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201497;
	b=5HBbjJskNqp5NzJoz7/XGPk5dqH4ZC6u9zeFv0ArTgETRqRxe/oibESj7kHFOkiBJdBC
	 taYvEO9zQwTS2GruKRjrYnUBZV0FunenhSj0t6hm+391O6wPFzTIrdP5yHOM1NYqLYqpX
	 105ah5fwok7Wq5kYqXnkGC38UvzfMcYCjVfC1aUc6K+jyBbvXI50B7eboQOad4rtmhi+r
	 g3BFqc7ycmzO7gm88bY+Yed97KRqGLe6N5i2QehuE1vriPlv76DOv7jcXiyCIRyFRdwFd
	 Pd2zAKL5KPGbYtOpXNvy41LIcM9hXq8T5tsM9nCRWa5+kQxGSV3C1Dh6NpJKMVfjdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201497;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3Me8MJx+m0jgAcPNvJJ7PQyO+vc+C8FT060QD+9O4f0=;
	b=e6OhVAkxT/OKgQw5lrrxqhuEw1ngQXRriwyLD9sEt9ElJIATPJTB3+ZGW3WEmkaw2Upb
	 JaRM5t9kJUuEOvoqcnNNRzBWoHbpS+4OP4Hx7Zk+veV42w0s+BTsseKZPB7c7iA3nDfER
	 FBQqri2aT19RBufhf8dU8iIq9NDVswDsqb6UVwrvKYZnGktxGJG0Y375N8dNDyYZeOB/U
	 Hl0WNHR6fQVSYs2rBZ1dtH/tCLhVevdXhrsIu+etsYM0rFatglmV1t24/Fx6RnpoWMNp1
	 omlkA6EpuzJpr8X/7KcQh1LpC+7mXdYAydu3hNyWEDpnkWLlDdl/9y4mwrKURD3k8vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kVIoss9/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F243606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVIoss9/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74B8C1F000DC;
	Fri, 25 Dec 2026 12:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201497;
	bh=3Me8MJx+m0jgAcPNvJJ7PQyO+vc+C8FT060QD+9O4f0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kVIoss9/lgmC5irYjmRUqNgrZlSSvCvEw5d76MStlDrDtyTtGGjz6qp21Tns8FT5T
	 T6DidqM5OVOeMLhO6lxJeZzK423Btft/JAmWu3gi68oUZFToEAjW4f091Aaam8gsWM
	 KkdyKW8u0rocye1trt7j/Vnu5Fcs5I5t52Fog4RjHVB6xml4Zsc5j6uHhEVizMxL++
	 NqvawZizIu+Y/48TMt6se0XnW6+A5oA0DV3R2dBujObxYzRsq8AH0OooI23mDNLIG9
	 hlGp0VL9mnoow1M6TegejOXHbvOufxFqjHEoSB9vjWt/y1oiTfohAgEnWqVlxgD3xC
	 9QDWD/oZoOc6w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:18 +0100
Subject: [PATCH mptcp-net v3 14/19] mptcp: pm: bound extra_subflows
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-14-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>, Quanye Yang <quanyeyang@proton.me>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2846; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=mwmGGZ3IaA7jOY8SvS5MsR+ZqeoScOjtqkkwwwaVRF0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1EtpMLhw8oFnhrvtmWssiZz0RT5WlB0uKdY2fFonGT
 ozRsJ/eUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMBFPK4Z/VtPsFm1N4rnwL3nu
 tv2tK18K/bR8MS2WdeIkluo1Ve+fZDD8T5hRdU9xvm6CoeDDE0WTP2itd06YZBswodXAZbtOykw
 nbgA=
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
index 085aa0018222..289a9235533f 100644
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

