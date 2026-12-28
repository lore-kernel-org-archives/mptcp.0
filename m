Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485997;
	b=DjxcTWnItNMnL1807ExHywyxptXxIK9WTpHiJ5KZ9r2tY88TWMtehINztXOrv6F1EjCl
	 Dt+D4fSF88GhBH1uaMBf/3XJblBxUp5JWmEsMoA+qyqonlyirfTadkqy/9P+6vpoSh1WZ
	 SkIOgtQGnG9fp8L28cisKIGCD+ScwiEt05pGSJNHrfEJZ2k+4YMuGyXxp+TDUYLWQAi3S
	 KDrWJC5CxyB1rLKQRyi5EWeERj4XbNbg8LVqyiL9rWeIMMen/LFe7+ZrHGWo1a05jO/SH
	 FGzLPIoXHmqXevw+M3GVXkRIdJlQwU2+fyFsfQ0IvTkntn2373H8DbGgsqqnQiJXzIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485997;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3Me8MJx+m0jgAcPNvJJ7PQyO+vc+C8FT060QD+9O4f0=;
	b=vtus8djqLG4/DgwRgwAIMRtlpCw9G5cADuhBm+sY+A0cJm8PlHq8RaZXrBPCgOlSLDw6
	 66aRu8Z/zhefP2hLSxJ2lR29J72GsCw7W/DCx/X/LklICUmy9Vbox1TxsRrEaf0DBCzBs
	 xJuX5RnQJdU7yoDb+Xx2K1lTOWq35w++PQ4RgrbSnNuwBOcM/jcODAF7Jbz/XH+T/Uy2/
	 NWLXyFM23bsCCCfxjeIfF81GgWrgZqluchxUv20YfBoIZ5Li2vvfOZxcuBJctjd8O6RHM
	 x3AleNWxvAixquHzuG/bWLZxMmZbVVHiIUEW5e1Nu/UoI7hF9PYAEUwCJm1wLx+FGPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMMVcZsM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA40606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMMVcZsM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0A91F000D9;
	Mon, 28 Dec 2026 19:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485997;
	bh=3Me8MJx+m0jgAcPNvJJ7PQyO+vc+C8FT060QD+9O4f0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UMMVcZsMcGrfkH8R6nl3Se0nmoYYIAYJTFWbKUO/BTREXCykwGWHV9ieSAAqzcsoD
	 t574roodYj1WfqjwRwlXoQX9RYHuINt1M7oanF0v5TowbQlS87yk+pByYat8pSQib+
	 Hn7Rmk7crZcJsFNJyKB9grVjWHDqClcBJpBt7kn98wUGA3jK4Fv7czarzua8BYlvDy
	 PTS4c37Qu3qSi/UZ7S4cMsNZMp4Y3lRhBvikuaontZrcA/Ra43iJnxokeO15nR3IsI
	 k50iwTdnqnUcH2lJAq856uRk5Z4XYwQz4pzGRx9T9a86cFZR0zIyW8MsgJ5xNpldfD
	 zFXiqbufpP48Q==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:56 +0100
Subject: [PATCH mptcp-net v4 14/19] mptcp: pm: bound extra_subflows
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-14-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>, Quanye Yang <quanyeyang@proton.me>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2846; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=mwmGGZ3IaA7jOY8SvS5MsR+ZqeoScOjtqkkwwwaVRF0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtt+eJ+/Oxq/X8oJR0PiVzMbol+uvnOTq67v7eGVj/
 Zs98+wedpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzk/neGf5piRiu3LztxbmZ2
 1/05qxaoG5+dtWXrK2eZucymHHlzjJkZGTaZztf1NFAv5BR8eZGxy0LL861+YePDlvmXfqVZ82n
 M4AEA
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

