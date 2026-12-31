Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=189.12.113.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717523;
	b=ziyghijRzHlQhPo6uK4f3F4O/U4hOYJQLTG8r8duwhDj9GAG0/jHAjU+HBEc5x45r44V
	 5YCJgVG//V04qnTUy4kMXlMHuB1+/auV2ukhdPY94MidflLhAGDVR4Am68Hz78zxIU/Kb
	 qJTjMKY2d/feGIe62NC4B81/ZbR9wd02O/aP20CbInbyHWCcAlzzYp/bqegBjpSAjWRWo
	 G4wIBhqyBYmg34piRE8rkOs+65gNvJR7lJm8DNZbJFhAviK0e3otdBR/eKI5rJ7KcIFIe
	 gVhUFTiqhk4AtMEgKk/mekq9/jQI0HT9E+fSsRAycwrnzrKfHR1wEKPMKJG/4ku4UBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717523;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=xxCqblvndhR4S+vJRHsXAFD3uGuyl2PpgzfqhAebTk4=;
	b=QNMKANxGyx95dKrmASt/v5V0yH9E4MbYUeG5ybVdIjk3ac+jaqYcwmGaYlvTIml/kRTj
	 tA5+aHeQP90gBoFhA++n7vgszthnxxch3VWNYeEgSy6XBC7MCeVCwiA4YfICFkw5XxpLJ
	 x2pvODlC0U8MeEE0UENOHJVPeIi97mv/UuKhLN9x6q4QdBW957LGfLqlUbQjpggj8Xugt
	 PbUTZQ8DZcAMsTMCtUF2SmFYACtzNuip+pkYvtuMwY3YvzCQOp7RLwRDODcxrEeRETQe2
	 hksFSPm5uZffy30L4E3+fPlB2J8hMP1sz5UFstj5GMmQp8NfgipmEq8wV68g9cRa1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=marliere.net;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=KNNKDbTW;
	arc=none smtp.remote-ip=189.12.113.213
Received: from mail.marliere.net (srv2254331.hstgr.cloud [189.12.113.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F032606A683
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 11:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F032606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marliere.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=KNNKDbTW
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0956AE0002;
	Thu, 31 Dec 2026 11:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1798717520;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xxCqblvndhR4S+vJRHsXAFD3uGuyl2PpgzfqhAebTk4=;
	b=KNNKDbTW2xRTKdOWJ5HrnqYOhs1IJ0DRSIfwzfBmBi5zxPBIecI5f76zsHfeP82DG7Ef+R
	s5rGr7PW85pH2c3rp1iU/Fhh6b5FCSbBvqNS4r8k6XoeIzUkP6uhG3J+7D4e8lCBMbpLVV
	xlTqsKgw6QCIMr2HizTZtwW4Lrkzf1rhRWehBcPG0Qy2ENPJhmufx2mrGPaUCBoVmy2dD6
	y6In+Wgqd6QGTbhCNvyHT020fSQUAYXlqHy0vPNtGjC6JheWwBKQkZmcTtBNnWX7amo7v8
	1QRL+zgzWcnm1yG1vB4RRk4QjL6YIPxlI3v++72s6+ZS/E6kbXWzB0bRHkYHsQ==
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 08:45:16 -0300
Message-Id: <DNYW57GL11DZ.2P4PPVP9XUVKK@marliere.net>
Cc: "Mat Martineau" <martineau@kernel.org>, "Geliang Tang"
 <geliang@kernel.org>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, "Shuah Khan" <shuah@kernel.org>,
 <netdev@vger.kernel.org>, <mptcp@lists.linux.dev>,
 <linux-kselftest@vger.kernel.org>
To: "Matthieu Baerts" <matttbe@kernel.org>,
 =?utf-8?b?UmljYXJkbyBCLiBNYXJsacOocmUgKFNVU0Up?= <ricardo@marliere.net>
From: =?utf-8?b?UmljYXJkbyBCLiBNYXJsacOocmUgKFNVU0Up?=
 <ricardo@marliere.net>
Subject: Re: [PATCH v2] selftests: mptcp: diag: Wait for all listeners
X-Mailer: aerc 0.22.0-54-g53c95c98ab7f
References: <20261231-selftests-net-mptcp-diag_listeners-v2-1-98a3b5511f28@marliere.net> <8648a31e-c9fc-4cf3-b4fa-171e97eb9f04@kernel.org>
In-Reply-To: <8648a31e-c9fc-4cf3-b4fa-171e97eb9f04@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Thu Dec 31, 2026 at 8:42 AM -03, Matthieu Baerts wrote:
> Hi Ricardo,
>
> On 31/12/2026 10:53, Ricardo B. Marli=C3=A8re (SUSE) wrote:
>> The "many listener sockets" check starts 100 mptcp_connect servers in th=
e
>> background and only waits for the last port to listen before counting th=
e
>> listening sockets. The servers are independent processes, so the earlier
>> ones are not guaranteed to be listening when the last one is. On a loade=
d
>> or low-CPU machine, ss then reports fewer than 100 sockets and both "man=
y
>> listener sockets" subtests fail, e.g.:
>>=20
>>   31 many listener sockets - mptcp      [FAIL] expected 100 found 88
>>   32 many listener sockets - subflows   [FAIL] expected 100 found 98
>>=20
>> Commit f05d2283d111 ("selftests: mptcp: diag: avoid extra waiting")
>> replaced a wait for each port with this wait for the last one, since
>> listing all sockets once per port is slow enough on debug kernels for th=
e
>> listeners to reach their poll timeout.
>>=20
>> The "many msk socket present" check before it starts 100 servers the
>> same way. A client whose server is not listening yet fails to connect
>> and exits, so the expected number of msk sockets is never reached.
>>=20
>> Instead, in both places, count the listening TCP sockets with one ss
>> call every 100 ms until all servers are listening, for at most 10
>> seconds.
>
> Thank you for the patch, it looks good to me:
>
> Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

Thanks! Would you prefer to use slowwait instead, as sashiko pointed out?

>
>
> @Net maintainers: please apply this directly in net-next (I suppose,
> even if it would help other CIs to have it in -net to avoid flaky
> results for a few months :) ), and ideally add:
>
> Fixes: f05d2283d111 ("selftests: mptcp: diag: avoid extra waiting")

I was told to not use Fixes: for selftests before.

>
>
> @Ricardo: for next time, please check:
>
>   https://docs.kernel.org/process/maintainer-netdev.html
>
> e.g. designate the tree in the prefix, Fixes tag, don=E2=80=99t repost yo=
ur
> patches within one 24h period.

Ah yes I always forget to add the prefix :(

>
>
> FYI, I have another fix for a different issue with diag, see:
>
> https://lore.kernel.org/20261127-mptcp-cmason-fixes-v4-9-3f393ea8c48d@ker=
nel.org

Nice, I didn't hit that one though !

Thank you!
-	Ricardo.


>
> (I have a new version I need to send.)
>
> Cheers,
> Matt


