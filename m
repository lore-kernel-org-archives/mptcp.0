Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743230;
	b=QDsqfJBVrmdHm9v3gFjCExHf23MhD+oqcBog4mH0sW6XfnUBCe1V7QcaJfSPRiRT4KAY
	 Y1Zt4/BpOGy3/9XfRCSA0et4fOKFoIbbmR6nze6fekuZFqeUkE3Jfggz/W6jZA6c5GzbI
	 VvOBG0hGn8iDwZ1Gw36zHVP+Ar0QQNfnms6VqzrqNRRiVvU0OsNsiBYxbATURIVY64Adh
	 1VaA4qI60cpW2mJLu+sB3Pob/nyFDuQTpsQVCfBu+HufNCdw6MIl74O+sp/vR4mXydKvv
	 4odOTMC8s8fQlLLlD4bp7esRzFK5TMuLDzAsZraHIHkU5ji1L6ePxz/Q5onFes+WMdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743230;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EPQBz0cHX5Q3NsxPWXXfAmOucbQriDO7w0dFGEXaYk4=;
	b=PPF23oBKqD5l72nCw7KsPiX8Z7xNyn6aOjyAO9rg8lmjnjbonWMNIyTPbIQnGP49UoNg
	 QMJHUyQvnSHbr/0cF6OOTNJSEz+Ij7kWHAau2hjEXda+3tQ5YEEAnGCuoF8haGG8hoa/n
	 2+47k3U6CxfVb7WM2BMHOnal0HXpmE9d0h+Jf8nGOSWUraFwh5LwBNAx6nqq7tNvszr5V
	 gG9WQCpmNDFFQf2RJ4ncb4zrOHZ2K9coLTbfTe54e6dXZ90C3xSWbhptNl12fndlU0tyz
	 2hDgml1+7dsy+YmCzSFSA8Y/uMQdPGVLCsTTuuhS2eue+qMeoVVzgZ3LYm8n/VJV7DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h58n5qca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA72C606A31F;
	Thu, 31 Dec 2026 18:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h58n5qca
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29D931F000C4;
	Thu, 31 Dec 2026 18:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743229;
	bh=EPQBz0cHX5Q3NsxPWXXfAmOucbQriDO7w0dFGEXaYk4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=h58n5qcaSfLYH0A6ya1FMWmlLhaTgfPwpww+heN4ZBQt//nhc7Hinkbb8oYr5evbR
	 BXhiwLa1ts3CJWsFKIaT0jnIo5hidgwJWszCFsbqcvhO2iDqHWdgWZFqfIj1vXCmev
	 vXGVbLfmVCRF4b6Ez6XS/RfKXW9f6Z9S11ezFvCpfhx98xVR7foYkU5/GyF71xEEQI
	 M+sHLBmhVpF2QRpbqVIqoOUSZpdRgh9RXanxN7Uiez2p8n6QwVHaKQ1X1aXkAWUKO/
	 F3Qp1arNp6d1o+i+nXaS60gUL2uv/0S7OxKTZDt/gQIx0+rehmdJhVy3SQulpvvZE2
	 AcxreyTyv/bSw==
Date: Thu, 31 Dec 2026 10:53:48 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: "Ricardo B. =?UTF-8?B?TWFybGnDqHJl?= (SUSE)" <ricardo@marliere.net>, Mat
 Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, mptcp@lists.linux.dev,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2] selftests: mptcp: diag: Wait for all listeners
Message-ID: <20261231105348.57d0924f@kernel.org>
In-Reply-To: <8648a31e-c9fc-4cf3-b4fa-171e97eb9f04@kernel.org>
References: <20261231-selftests-net-mptcp-diag_listeners-v2-1-98a3b5511f28@marliere.net>
	<8648a31e-c9fc-4cf3-b4fa-171e97eb9f04@kernel.org>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 31 Dec 2026 12:42:29 +0100 Matthieu Baerts wrote:
> @Net maintainers: please apply this directly in net-next (I suppose,
> even if it would help other CIs to have it in -net to avoid flaky
> results for a few months :) ), and ideally add:

net-next is closed, please take this..
