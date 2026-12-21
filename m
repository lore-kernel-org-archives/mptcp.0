Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851159;
	b=ORFRzqHwxNpBM2axzRURCXDkQIJrgPr53ffhQxOIdsGCF/vHebxDeD8i0rWZrTnV9hS0
	 VbgVIlg9yXndaWaCf58eKlMdYhBxW4chi491ePopyVBY4PdO4EiUjZoyl948UyJN//KCd
	 ZbJh4z/Yh7NYylD0rPnPRLB3qxII59CbeK+p/ZY+KocWqo8kMJxMJmUbh7mXoBAZ5a3Sf
	 07Pq32hNJ5wsf/aGYKz+11Szknl7UcX4XjlJmKBtTzNj0q33DFX3CdD9zT7sOkiezE2K1
	 gTXbi6SPwU1FvBYPPz2XHtlyv7ZcZuCIuXPqN9/ENpqt+v1rJWvXCXDmKkXzfGAJNtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851159;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6zfsh4WFFUZjuffybxxMojAWw7sHbB1dpeuD246BCcA=;
	b=dpb+tqLP4mU97HLzefiCjIsJCzpGnNk20zj+d4anz6cMt9IuO7FTI2FyJnde3Rfj9Scx
	 QXPk5Um+V/v29LvZKY1FkZUS8d4Y4pMbs0HayUNBscdFPwyXOnIj+tUy3ZeFRiQbOwsbt
	 4YgDeXaw+ru7oy7S/XR555z2S4Ejbrul8OmuA2kgIlFwvKWiR4z0BOk0BNHcYV+GpJmDo
	 8a1ALkWUb1CYQ9wf0/+bXWDRJFHe19gpyqkwe5m5KzJJrtaSYX+y1aGqkn/HSq17aHQz3
	 tA7XFjZIVqAOXQJdyF0VNHwOI527MDOlM0iIAE+oSgxtLkI0V1seE4OoZ5TCZbZX2ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UamI7ro8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35AE606A6A9
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UamI7ro8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02ADA1F000DB;
	Mon, 21 Dec 2026 11:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851159;
	bh=6zfsh4WFFUZjuffybxxMojAWw7sHbB1dpeuD246BCcA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UamI7ro8Au5fnEGyoAGmYgTgKr86vmcSJdxHXL2ipRhxAq0ZDS/de3fhTI4foSsQn
	 BIMUyR8Zp4L2q5bpDBauw35aqXoH22HcMgdZz4KCAkuNhIz13v8TnNKF46pVIhKoLj
	 QaaR8h6CUdiQrl1PlEAZqc73mqcRytlzX6fw2WCIge9R5jbSmqpbWap6FytIflCFWq
	 LamiQa6DJiQpEWTOABBrjznYxeqMB4mLugm17Bpc1cJNPc+d7hL2wsh/5fmz/5zoKA
	 9FmiuGbL3vP7brv2f6j+h8muGRuYOjO27+r0m0u8UL6SddLa0tNpxeqFFCsM1ra/2S
	 vuTM+JW3rip2g==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:33 +0100
Subject: [PATCH mptcp-next mptcp-net v7 15/15] selftests: mptcp: userspace:
 clear local address entries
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
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-15-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4968; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=AaU45Ih+rxf5PgR+OkAHYnp1JuQb6DtDIuNxorMxwZk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI1OTg/eue9uPe3ekntzP6FebPORj4xCnR7lNk71briP
 U/pP9v4jlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgInYT2Nk2NLiOYnfYc++m1HO
 yvXZPxIlBW5z+inoTA/PMna4xrTiPcN/z6SwzgCR7gWPeDurHt29+lNK2Yx9essOz8NqVqWfvVe
 yAQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

Now that the address entries are only removed from the local address
list when the userspace daemon asks for it, with MPTCP_PM_CMD_REMOVE,
they are no longer removed when a subflow is destroyed.

To make the userspace PM selftests pass, explicitly remove the ID 23
used by each subflow subtest, on the side creating this subflow: without
that, the next subtests cannot use the same address with another ID, or
the same ID with another address. Only the local address entry is
cleared here: no RM_ADDR is sent, because this address is not announced,
and its subflow has already been destroyed.

With older kernels, the address is already removed with its subflow:
only remove it when it is still there, not to get errors. It has to be
there when all the features are expected, to validate the new behaviour.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v5: new, Geliang's patch from
    https://patch.msgid.link/14518c91935dd1dab033fc9a86d3f7ebfacfbe09.1782513313.git.tanggeliang@kylinos.cn
    commit message reworded.
v6: no RM_ADDR is sent: comments and commit message reworded, incl. the
    title. (Clashiko)
v7: support older kernels, and clarify when the entries are removed.
    (Clashiko, Sashiko)
---
 tools/testing/selftests/net/mptcp/userspace_pm.sh | 25 +++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/tools/testing/selftests/net/mptcp/userspace_pm.sh b/tools/testing/selftests/net/mptcp/userspace_pm.sh
index 30a809752d1b..6efc35d81438 100755
--- a/tools/testing/selftests/net/mptcp/userspace_pm.sh
+++ b/tools/testing/selftests/net/mptcp/userspace_pm.sh
@@ -564,6 +564,17 @@ verify_subflow_events()
 	check_expected "type" "token" "daddr" "dport" "family" "saddr" "locid" "remid"
 }
 
+# $1: ns ; $2: id ; $3: token
+# With older kernels, an address was removed with its subflow
+clear_local_addr()
+{
+	ip netns exec "${1}" ./pm_nl_ctl get "${2}" token "${3}" &>/dev/null ||
+		mptcp_lib_fail_if_expected_feature "addr kept after dsf" ||
+		return 0
+
+	ip netns exec "${1}" ./pm_nl_ctl rem id "${2}" token "${3}"
+}
+
 test_subflows()
 {
 	print_title "Subflows v4 or v6 only tests"
@@ -603,6 +614,8 @@ test_subflows()
 	verify_subflow_events "$server_evts" "$SUB_CLOSED" "$server4_token" "$AF_INET" "10.0.2.1"\
 			      "10.0.2.2" "$client4_port" "23" "$client_addr_id" "ns1" "ns2"
 
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns1" 23 "$server4_token"
 	# RM_ADDR from client to server machine
 	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
 	   "$client4_token"
@@ -642,6 +655,8 @@ test_subflows()
 			      "dead:beef:2::1" "dead:beef:2::2" "$client6_port" "23"\
 			      "$client_addr_id" "ns1" "ns2"
 
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns1" 23 "$server6_token"
 	# RM_ADDR from client to server machine
 	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
 	   "$client6_token"
@@ -680,6 +695,8 @@ test_subflows()
 	verify_subflow_events "$server_evts" "$SUB_CLOSED" "$server4_token" "$AF_INET" "10.0.2.1"\
 			      "10.0.2.2" "$new4_port" "23" "$client_addr_id" "ns1" "ns2"
 
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns1" 23 "$server4_token"
 	# RM_ADDR from client to server machine
 	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
 	   "$client4_token"
@@ -721,6 +738,8 @@ test_subflows()
 	# RM_ADDR from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server4_token"
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns2" 23 "$client4_token"
 	sleep 0.5
 
 	# Attempt to add a listener at dead:beef:2::1:<subflow-port>
@@ -760,6 +779,8 @@ test_subflows()
 	# RM_ADDR6 from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server6_token"
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns2" 23 "$client6_token"
 	sleep 0.5
 
 	# Attempt to add a listener at 10.0.2.1:<new-port>
@@ -797,6 +818,8 @@ test_subflows()
 	# RM_ADDR from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server4_token"
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns2" 23 "$client4_token"
 }
 
 test_subflows_v4_v6_mix()
@@ -844,6 +867,8 @@ test_subflows_v4_v6_mix()
 	# RM_ADDR from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server6_token"
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns2" 23 "$client6_token"
 	sleep 0.5
 }
 

-- 
2.55.0

