Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110776;
	b=Y6645Te83nIb1Wvr9bDEOQSpdogp2g6yJHzn5OKTf2tEofhWi7oHs3rhmaeXPbOAsciw
	 jtdtb/PxGMQuCz+/ezsjDtBVrqJpfjRQ4Ze4yhx2/0Odop3QKgCMDR+OMfxosfTun9aeD
	 YkOCtMeh2YrcK6N+k1tiDc6S2SuSh5QryS5HX/lAbkWkwnj80Cc8VFS/Ox1kaXAz1xlt7
	 KTvnFxMxvMQMnWuu1J9ZJsjBHGWwF16CSR7CmzSo0fysUWXwOZE4HYEHOffWhVXrIWG5D
	 FVtGs0a2tBMMhhR7JZmCKYYPtPp/E0D/38vot4Ovz9NB8ggtUE8m410r2a5Qak7wEpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110776;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Qsv6jo8i0OkkwE89wtvg/xyTXuk721T4l5rQeYXh3xw=;
	b=y8uxCi9VL9Q5UbzG0jXWG1TNKnjRs/CxzCVxFXs6dpSGo/BpS6FBifIKRcU2gh/92l5C
	 2FRnsk6e7GZWfLFjgZ47H61AcJ0quuMnAIK2J9BjyjhtqXKXB167cyxkiWpFXKwO4kjP9
	 RHP57cHu6897UZMiWA5rNdTol/gZdghKSgntGb4bAAbEcaVLEE71KXQ+2vaYhYeOcS3qE
	 5tALYyFT93uCVx7dM358YADKaKkvqPN3wh+/SwYwS7SrF+vTT/1FvD256+0HgEqLmXTgS
	 V1yG/0WkihBWtsV5/XaLb28EkTAU4GiSEvvLBIRv1SuX6BstmwD+7hdqkwQuN9wQNqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHuUYdo6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B06606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHuUYdo6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEAC71F000DA;
	Thu, 24 Dec 2026 11:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110776;
	bh=Qsv6jo8i0OkkwE89wtvg/xyTXuk721T4l5rQeYXh3xw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CHuUYdo64yvvAUU6rk/uCLVc2EtFoUV+dNtpXQpnY/ruvCvHZfA2l0EGqs+dkIL2W
	 DhwOPq9IYcu6uv0F6RJlzK/I+Vu2QkryXxre2PzxYSE7AlKZsQYkHz+ZfMi1QAp16S
	 4HTVbV+kcWzJ1RYH8X1M4d1viGoWYqV+5L4jQVPkm/qu9LnRtDt5JbFNPaTBeMaD9Y
	 dSeQx4Ujioe45iKCVtZIgpfTBPTrY7ZR3ca4KGlygUUQByJATrB4GNNAonyezuZicz
	 R9MCIq3vwhmjoItJqmY8YF8vxqciWg87v3Duj+gbPqkBev2T1QCg4IirRCxHASLr7m
	 p/o6qOkQ7teTw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:12:12 +0100
Subject: [PATCH mptcp-next mptcp-net v9 19/19] selftests: mptcp: userspace:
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-19-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5257; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=RW9d+IyMDMRcXrTQrMeVg1B/DoiPeRbqtoJTY/Tgmag=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/qkesgufWaYy+++yC7/nt7Rmt0WUrbrO94Z9maf6m
 1XNcXKKHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABOxiGZkuH3Vs90w/5h7bl8w
 u8GFe3yXdxt/MNgg8GJCmV9buNm814wMf1YoRl6Q3ccjl6OZ8SK8IGldxkzPiQXlLan63aw+v3Y
 zAwA=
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
If not, or if it cannot be removed, the test is marked as failed.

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
v9: mark the test as failed after an error, without exiting. (Clashiko)
---
 tools/testing/selftests/net/mptcp/userspace_pm.sh | 34 +++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/tools/testing/selftests/net/mptcp/userspace_pm.sh b/tools/testing/selftests/net/mptcp/userspace_pm.sh
index 30a809752d1b..b4dc38a0f4b0 100755
--- a/tools/testing/selftests/net/mptcp/userspace_pm.sh
+++ b/tools/testing/selftests/net/mptcp/userspace_pm.sh
@@ -564,6 +564,26 @@ verify_subflow_events()
 	check_expected "type" "token" "daddr" "dport" "family" "saddr" "locid" "remid"
 }
 
+# $1: ns ; $2: id ; $3: token
+# With older kernels, an address was removed with its subflow
+clear_local_addr()
+{
+	local err
+
+	if ip netns exec "${1}" ./pm_nl_ctl get "${2}" token "${3}" &>/dev/null; then
+		ip netns exec "${1}" ./pm_nl_ctl rem id "${2}" token "${3}" &&
+			return
+		err="not removed"
+	elif mptcp_lib_expect_all_features; then
+		err="not found"
+	else
+		return
+	fi
+
+	print_test "Clear local address after ${test_name}"
+	test_fail "${err}"
+}
+
 test_subflows()
 {
 	print_title "Subflows v4 or v6 only tests"
@@ -603,6 +623,8 @@ test_subflows()
 	verify_subflow_events "$server_evts" "$SUB_CLOSED" "$server4_token" "$AF_INET" "10.0.2.1"\
 			      "10.0.2.2" "$client4_port" "23" "$client_addr_id" "ns1" "ns2"
 
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns1" 23 "$server4_token"
 	# RM_ADDR from client to server machine
 	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
 	   "$client4_token"
@@ -642,6 +664,8 @@ test_subflows()
 			      "dead:beef:2::1" "dead:beef:2::2" "$client6_port" "23"\
 			      "$client_addr_id" "ns1" "ns2"
 
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns1" 23 "$server6_token"
 	# RM_ADDR from client to server machine
 	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
 	   "$client6_token"
@@ -680,6 +704,8 @@ test_subflows()
 	verify_subflow_events "$server_evts" "$SUB_CLOSED" "$server4_token" "$AF_INET" "10.0.2.1"\
 			      "10.0.2.2" "$new4_port" "23" "$client_addr_id" "ns1" "ns2"
 
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns1" 23 "$server4_token"
 	# RM_ADDR from client to server machine
 	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
 	   "$client4_token"
@@ -721,6 +747,8 @@ test_subflows()
 	# RM_ADDR from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server4_token"
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns2" 23 "$client4_token"
 	sleep 0.5
 
 	# Attempt to add a listener at dead:beef:2::1:<subflow-port>
@@ -760,6 +788,8 @@ test_subflows()
 	# RM_ADDR6 from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server6_token"
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns2" 23 "$client6_token"
 	sleep 0.5
 
 	# Attempt to add a listener at 10.0.2.1:<new-port>
@@ -797,6 +827,8 @@ test_subflows()
 	# RM_ADDR from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server4_token"
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns2" 23 "$client4_token"
 }
 
 test_subflows_v4_v6_mix()
@@ -844,6 +876,8 @@ test_subflows_v4_v6_mix()
 	# RM_ADDR from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server6_token"
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	clear_local_addr "$ns2" 23 "$client6_token"
 	sleep 0.5
 }
 

-- 
2.55.0

